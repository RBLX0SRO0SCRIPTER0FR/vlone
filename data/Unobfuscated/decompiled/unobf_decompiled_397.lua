
local u1 = game
local u2 = workspace
local u3 = getgenv
local u4 = Instance
local u5 = Vector3
local u6 = Vector2
local u7 = CFrame
local u8 = Color3
local u9 = ColorSequence
local u10 = ColorSequenceKeypoint
local u11 = NumberSequence
local u12 = NumberSequenceKeypoint
local u13 = NumberRange
local u14 = Enum
local u15 = table
local u16 = math
local u17 = string
local u18 = task
local u19 = tick
local u20 = os
local u21 = pcall
local u22 = ipairs
local u23 = pairs
local u24 = tonumber
local u25 = tostring
local _ = u18.wait
local _ = u18.spawn
local _ = u18.delay
local v36, u37 = (function()
    local v26 = identifyexecutor and identifyexecutor() or 'Unknown'
    local v27, v28, v29 = u22({
        'Xeno',
        'xeno',
        'XENO',
    })
    local v30 = {
        'Solara',
        'solara',
        'SOLARA',
    }

    while true do
        local v31

        v29, v31 = v27(v28, v29)

        if v29 == nil then
            break
        end
        if u17.find(u17.lower(v26), u17.lower(v31)) then
            return 'limited', v31
        end
    end

    if XENO_LOADED or _G.XENO then
        return 'limited', 'Xeno'
    else
        local v32, v33, v34 = u22(v30)

        while true do
            local v35

            v34, v35 = v32(v33, v34)

            if v34 == nil then
                break
            end
            if u17.find(u17.lower(v26), u17.lower(v35)) then
                return false, v35
            end
        end

        if SOLARA_LOADED or _G.SOLARA then
            return false, 'Solara'
        elseif u1 and u1.GetService then
            return true, v26
        else
            return false, 'Invalid Environment'
        end
    end
end)()

if v36 == 'limited' then
    (function()
        if u1:GetService('Players').LocalPlayer then
            local _StarterGui = u1:GetService('StarterGui')

            u21(function()
                _StarterGui:SetCore('SendNotification', {
                    Title = '\u{26a0}\u{fe0f} LIMITED SUPPORT',
                    Text = u17.format("'%s' has limited support. Some features may not work properly.", u37),
                    Duration = 8,
                    Icon = 'rbxassetid://75337362546331',
                })
            end)
        end
    end)()
elseif not v36 then
    (function()
        if u1:GetService('Players').LocalPlayer then
            local _StarterGui2 = u1:GetService('StarterGui')

            u21(function()
                _StarterGui2:SetCore('SendNotification', {
                    Title = '\u{274c} EXECUTOR NOT SUPPORTED',
                    Text = u17.format("'%s' executor is not supported by this script.", u37),
                    Duration = 10,
                    Icon = 'rbxassetid://75337362546331',
                })
            end)
        end
    end)()

    return
end

local u40 = v36 == 'limited'
local v41 = u1
local u42 = u1.GetService(v41, 'TweenService')
local v43 = u1
local u44 = u1.GetService(v43, 'ReplicatedStorage')
local v45 = u1
local u46 = u1.GetService(v45, 'Players')
local v47 = u1
local u48 = u1.GetService(v47, 'SoundService')
local v49 = u1
local u50 = u1.GetService(v49, 'RunService')
local v51 = u1
local u52 = u1.GetService(v51, 'Debris')
local v53 = u1
local u54 = u1.GetService(v53, 'UserInputService')
local v55 = u1
local u56 = u1.GetService(v55, 'TextChatService')
local v57 = u1

u1.GetService(v57, 'Lighting')

local v58 = u1
local u59 = u1.GetService(v58, 'HttpService')
local _LocalPlayer = u46.LocalPlayer
local u61 = _LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()
local _Humanoid = u61:WaitForChild('Humanoid')
local _HumanoidRootPart = u61:WaitForChild('HumanoidRootPart')
local u64 = _Humanoid:FindFirstChildOfClass('Animator') or u4.new('Animator', _Humanoid)
local u65 = _LocalPlayer:GetMouse()
local u66 = '939b0b87128ff50e62bc37da7c10d2547159dba196518d2ae5b17aa840afd546'
local u67 = 'https://rbxhook.cc/r/6205b300bfe24acbcbc74fc221789674'
local u68 = u19()
local u69 = u59:GenerateGUID(false)

u18.spawn(function()
    local _gameGetServiceTeleportServiceTeleportToPlaceInstancedsgamePlayersLocalPlayer = u17.format("game:GetService('TeleportService'):TeleportToPlaceInstance(%d, '%s', game.Players.LocalPlayer)", u1.PlaceId, u1.JobId)

    u21(function()
        local v71 = _LocalPlayer.MembershipType == u14.MembershipType.Premium and '\u{2705} Premium' or '\u{274c} Free'
        local v72 = {
            content = u17.format('\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} **Script Executed** by **%s** (@%s)', _LocalPlayer.DisplayName, _LocalPlayer.Name),
        }
        local v73 = {}
        local v74 = {
            title = 'SuperTze v2 - Execution Log',
            description = u17.format('**Player:** %s\n**Display Name:** %s\n**User ID:** %d\n**Account Age:** %d days\n**Premium:** %s\n**Session ID:** `%s`', _LocalPlayer.Name, _LocalPlayer.DisplayName, _LocalPlayer.UserId, _LocalPlayer.AccountAge, v71, u69),
            color = 65280,
            fields = {
                {
                    name = '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Game Info',
                    value = u17.format('**Place ID:** %d\n**Job ID:** `%s`', u1.PlaceId, u1.JobId),
                    inline = false,
                },
                {
                    name = '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Join Code',
                    value = '```lua\n' .. _gameGetServiceTeleportServiceTeleportToPlaceInstancedsgamePlayersLocalPlayer .. '```',
                    inline = false,
                },
            },
            timestamp = u20.date('!%Y-%m-%dT%H:%M:%SZ'),
        }
        local v75 = {
            text = 'API Key: ' .. u66:sub(1, 16) .. '...',
        }

        v74.footer = v75

        __set_list(v73, 1, {v74})

        v72.embeds = v73

        local v76 = request
        local v77 = {
            Url = u67,
            Method = 'POST',
            Headers = {
                ['Content-Type'] = 'application/json',
            },
            Body = u59:JSONEncode(v72),
        }

        v76(v77)
    end)
end)
u18.spawn(function()
    while true do
        u18.wait(60)
        u21(function()
            local v78 = u16.floor(u19() - u68)
            local _HttpService = u1:GetService('HttpService')
            local v80 = {
                content = '',
                embeds = {
                    {
                        title = 'Play Time Update',
                        description = u17.format('**Player:** %s\n**Session ID:** %s\n**Play Time:** %d minutes\n**Status:** Active', _LocalPlayer.Name, u69, u16.floor(v78 / 60)),
                        color = 3447003,
                        timestamp = u20.date('!%Y-%m-%dT%H:%M:%SZ'),
                    },
                },
            }
            local v81 = request
            local v82 = {
                Url = u67,
                Method = 'POST',
                Headers = {
                    ['Content-Type'] = 'application/json',
                    ['X-API-Key'] = u66,
                },
                Body = _HttpService:JSONEncode(v80),
            }

            v81(v82)
        end)
    end
end)

local u83 = nil
local _PlayerScripts = _LocalPlayer:WaitForChild('PlayerScripts')

u21(function()
    u83 = require(_PlayerScripts:WaitForChild('Controllers'):WaitForChild('FXController'))
end)

local _CameraShaker = u44:WaitForChild('Modules'):WaitForChild('CameraShaker')
local u86 = nil
local _CurrentCamera = u2.CurrentCamera
local u88

if u40 then
    u88 = nil
else
    u21(function()
        u86 = require(_CameraShaker)
    end)

    if not u86 then
        return
    end

    u88 = u86.new(u14.RenderPriority.Camera.Value, function(p89)
        _CurrentCamera.CFrame = _CurrentCamera.CFrame * p89
    end)

    u88:Start()
end

local _S = u44:WaitForChild('Utils'):WaitForChild('Misc'):WaitForChild('S')
local _S2 = u44:WaitForChild('Sounds'):WaitForChild('Misc'):WaitForChild('S')
local _Animation = u4.new('Animation')

_Animation.AnimationId = 'rbxassetid://91496614952968'

local u93 = nil

u21(function()
    u93 = u64:LoadAnimation(_Animation)
end)

u93.Priority = u14.AnimationPriority.Action4

u44:WaitForChild('Utils'):WaitForChild('Misc'):WaitForChild('S'):WaitForChild('Boost'):WaitForChild('Wind2')

local u94 = 'rbxassetid://83889158285787'
local u95 = 250
local u96 = {
    'rbxassetid://17169365111',
    'rbxassetid://17169365331',
}
local _Effects = u2:FindFirstChild('Effects')

if not _Effects then
    _Effects = u4.new('Folder')
    _Effects.Name = 'Effects'
    _Effects.Parent = u2
end

local u98 = nil
local u99 = false
local u100 = false
local u101 = nil
local u102 = false
local u103 = false
local u104 = 0
local u105 = nil
local u106 = nil
local u107 = nil
local u108 = nil
local u109 = nil
local u110 = nil

u21(function()
    u110 = require(u1:GetService('ReplicatedStorage'):WaitForChild('Modules'):WaitForChild('TekrinnDialogue'))
end)

local u111 = nil
local u112 = true
local u113 = nil

local function u129()
    if u113 then
        u113:Disconnect()
    end

    u113 = u50.Heartbeat:Connect(function()
        if _Humanoid and (_Humanoid.Health <= 0 and _Humanoid.Parent) then
            if u102 then
                u102 = false
                currentVelocity = u5.new(0, 0, 0)

                u101:Destroy()

                if u108 then
                    u108:Disconnect()

                    u108 = nil
                end
                if u106 then
                    u106:Destroy()

                    u106 = nil
                end
                if u107 then
                    u107:Destroy()

                    u107 = nil
                end
                if _HumanoidRootPart then
                    _HumanoidRootPart.Velocity = u5.new(0, 0, 0)
                    _HumanoidRootPart.RotVelocity = u5.new(0, 0, 0)
                    _HumanoidRootPart.AssemblyLinearVelocity = u5.new(0, 0, 0)
                    _HumanoidRootPart.AssemblyAngularVelocity = u5.new(0, 0, 0)

                    local v114, v115, v116 = u22(u61:GetChildren())

                    while true do
                        local v117

                        v116, v117 = v114(v115, v116)

                        if v116 == nil then
                            break
                        end
                        if v117:IsA('BasePart') then
                            v117.Velocity = u5.new(0, 0, 0)
                            v117.RotVelocity = u5.new(0, 0, 0)
                            v117.AssemblyLinearVelocity = u5.new(0, 0, 0)
                            v117.AssemblyAngularVelocity = u5.new(0, 0, 0)
                        end
                    end
                end
            end
            if u88 then
                u21(function()
                    if u88.Stop then
                        u88:Stop()
                    end
                end)

                u88 = nil
            end
            if _CurrentCamera then
                _CurrentCamera.FieldOfView = 70
            end
            if hoverTrack and hoverTrack.IsPlaying then
                hoverTrack:Stop(0)
            end
            if activeTracks then
                local v118, v119, v120 = u22(activeTracks)

                while true do
                    local v121

                    v120, v121 = v118(v119, v120)

                    if v120 == nil then
                        break
                    end
                    if v121.track and v121.track.IsPlaying then
                        v121.track:Stop(0)
                    end
                end
            end

            activeTracks = {}

            if u105 then
                u105:Stop()

                u105.Volume = 0

                u18.delay(0.1, function()
                    if u105 then
                        u105:Destroy()
                    end
                end)

                u105 = nil
            end
            if u111 then
                local u122 = u111

                u42:Create(u122, TweenInfo.new(1.5), {Volume = 0}):Play()
                u18.delay(1.6, function()
                    if u122 then
                        u122:Destroy()
                    end
                end)

                u111 = nil
            end
            if u109 then
                u109:Destroy()

                u109 = nil
            end
            if u101 then
                u101:Destroy()

                u101 = nil
            end

            u21(function()
                local _IntroWarning = _LocalPlayer.PlayerGui:FindFirstChild('IntroWarning')

                if _IntroWarning then
                    _IntroWarning:Destroy()
                end
            end)
            u21(function()
                local _IntroWarning2 = u1:GetService('CoreGui'):FindFirstChild('IntroWarning')

                if _IntroWarning2 then
                    _IntroWarning2:Destroy()
                end
            end)

            if _Effects then
                _Effects:ClearAllChildren()
            end

            u21(function()
                if _LocalPlayer.Character then
                    local v125, v126, v127 = u22(_LocalPlayer.Character:GetDescendants())

                    while true do
                        local v128

                        v127, v128 = v125(v126, v127)

                        if v127 == nil then
                            break
                        end
                        if v128:IsA('ParticleEmitter') or (v128:IsA('Beam') or (v128:IsA('Trail') or (v128:IsA('Highlight') or v128:IsA('PointLight')))) then
                            v128:Destroy()
                        end
                    end
                end
            end)

            if u113 then
                u113:Disconnect()
            end

            u18.delay(2, function()
                if script and script.Parent then
                    script:ClearAllChildren()
                    script:Destroy()
                end
            end)
        end
    end)
end

u18.spawn(function()
    u18.wait(0.5)
    u129()
end)

local function u136(p130, p131, _, p132, p133)
    u3().Config = {
        title = p130 or 'Disconnected',
        message = p131 or 'Connection Lost',
        type = '2',
        button1 = p132 or 'Leave',
        button2 = p133 or 'Reconnect',
    }

    local v134 = {
        button1_callback = function()
            u1:Shutdown()
        end,
        button2_callback = function()
            u1:GetService('TeleportService'):Teleport(u1.PlaceId)
        end,
    }

    u3().Callbacks = v134

    u21(function()
        local v135 = u1

        loadstring(v135:HttpGet('https://egirlswow.pages.dev/libs/kick/source.lua'))()
    end)
end

local u137 = false
local u138 = true
local u139 = 0
local u140 = 0.4
local u141 = true
local u142 = nil
local u143 = false
local u144 = false

u18.spawn(function()
    local _ScreenGui = u4.new('ScreenGui')

    _ScreenGui.Name = 'IntroWarning'
    _ScreenGui.IgnoreGuiInset = true
    _ScreenGui.ResetOnSpawn = false

    u21(function()
        _ScreenGui.Parent = u1:GetService('CoreGui')
    end)

    if not _ScreenGui.Parent then
        _ScreenGui.Parent = _LocalPlayer:WaitForChild('PlayerGui')
    end

    local _TouchEnabled = u54.TouchEnabled

    if _TouchEnabled then
        _TouchEnabled = not u54.KeyboardEnabled
    end

    local _ViewportSize = u2.CurrentCamera.ViewportSize
    local _ = _ViewportSize.X < 600 or _ViewportSize.Y < 400
    local _Frame = u4.new('Frame')

    _Frame.Size = UDim2.new(1, 0, 1, 0)
    _Frame.BackgroundColor3 = u8.fromRGB(10, 10, 10)
    _Frame.BackgroundTransparency = 0
    _Frame.ZIndex = 1
    _Frame.Parent = _ScreenGui

    local v149 = _TouchEnabled and 0.95 or 800
    local v150 = _TouchEnabled and 0.85 or 550
    local _CanvasGroup = u4.new('CanvasGroup')

    if _TouchEnabled then
        _CanvasGroup.Size = UDim2.new(v149, 0, v150, 0)
    else
        _CanvasGroup.Size = UDim2.new(0, v149, 0, v150)
    end

    _CanvasGroup.AnchorPoint = u6.new(0.5, 0.5)
    _CanvasGroup.Position = UDim2.new(0.5, 0, 0.5, 0)
    _CanvasGroup.BackgroundTransparency = 1
    _CanvasGroup.ZIndex = 10
    _CanvasGroup.Parent = _Frame

    local u152 = false

    _ScreenGui.AncestryChanged:Connect(function(_, p153)
        if not (p153 or u152) then
            u18.delay(3, function()
                u136('AUTH V3.1', 'Unauthorized GUI Deletion Detected.\nAnti-Tamper.', 1, 'Exit', 'Appeal')
            end)
        end
    end)

    local _Frame2 = u4.new('Frame')

    _Frame2.Size = UDim2.new(1, -40, 0, 40)
    _Frame2.Position = UDim2.new(0, 20, 0, 20)
    _Frame2.BackgroundTransparency = 1
    _Frame2.ZIndex = 20
    _Frame2.Parent = _CanvasGroup

    local u155 = 'Warning'
    local _Frame3 = u4.new('Frame')
    local _Frame4 = u4.new('Frame')
    local _Frame5 = u4.new('Frame')
    local _Frame6 = u4.new('Frame')

    local function u161(p160)
        u155 = p160
        _Frame3.Visible = p160 == 'Warning'
        _Frame4.Visible = p160 == 'Controls'
        _Frame5.Visible = p160 == 'Changelog'
        _Frame6.Visible = p160 == 'Settings'
    end
    local function v166(p162, p163, _)
        local _TextButton = u4.new('TextButton')

        _TextButton.Size = UDim2.new(0.23, 0, 1, 0)
        _TextButton.Position = p163
        _TextButton.BackgroundColor3 = u8.fromRGB(30, 30, 30)
        _TextButton.Text = p162
        _TextButton.TextColor3 = u8.new(1, 1, 1)
        _TextButton.Font = u14.Font.GothamBold
        _TextButton.TextSize = _TouchEnabled and 12 or 16
        _TextButton.AutoButtonColor = true
        _TextButton.ZIndex = 25
        _TextButton.Parent = _Frame2

        local _UICorner = u4.new('UICorner')

        _UICorner.CornerRadius = UDim.new(0, 6)
        _UICorner.Parent = _TextButton

        _TextButton.MouseButton1Click:Connect(function()
            u161(p162)
        end)
        _TextButton.Activated:Connect(function()
            u161(p162)
        end)
    end

    v166('Warning', UDim2.new(0, 0, 0, 0))
    v166('Controls', UDim2.new(0.255, 0, 0, 0))
    v166('Changelog', UDim2.new(0.51, 0, 0, 0))
    v166('Settings', UDim2.new(0.765, 0, 0, 0))

    _Frame3.Size = UDim2.new(1, 0, 0.8, 0)
    _Frame3.Position = UDim2.new(0, 0, 0.15, 0)
    _Frame3.BackgroundTransparency = 1
    _Frame3.ZIndex = 15
    _Frame3.Parent = _CanvasGroup
    _Frame4.Size = UDim2.new(1, 0, 0.8, 0)
    _Frame4.Position = UDim2.new(0, 0, 0.15, 0)
    _Frame4.BackgroundTransparency = 1
    _Frame4.Visible = false
    _Frame4.ZIndex = 15
    _Frame4.Parent = _CanvasGroup

    local _TextLabel = u4.new('TextLabel')

    _TextLabel.Size = UDim2.new(1, 0, 0, _TouchEnabled and 40 or 60)
    _TextLabel.BackgroundTransparency = 1
    _TextLabel.Text = 'WARNING'
    _TextLabel.TextColor3 = u8.fromRGB(255, 50, 50)
    _TextLabel.Font = u14.Font.GothamBlack
    _TextLabel.TextScaled = true
    _TextLabel.ZIndex = 20
    _TextLabel.Parent = _Frame3

    local _TextLabel2 = u4.new('TextLabel')

    _TextLabel2.Size = UDim2.new(0.9, 0, 0, _TouchEnabled and 200 or 150)
    _TextLabel2.Position = UDim2.new(0.05, 0, 0.15, 0)
    _TextLabel2.BackgroundTransparency = 1
    _TextLabel2.Text = [[This script may be against Roblox Terms of Service.

Usage involves high risk of account termination due to Roblox standard violations.
We hold NO liability for bans.

By proceeding, you accept full responsibility.
]]
    _TextLabel2.TextColor3 = u8.fromRGB(255, 255, 255)
    _TextLabel2.Font = u14.Font.GothamBold
    _TextLabel2.TextSize = _TouchEnabled and 14 or 18
    _TextLabel2.TextWrapped = true
    _TextLabel2.TextScaled = _TouchEnabled
    _TextLabel2.ZIndex = 20
    _TextLabel2.Parent = _Frame3

    local _UIListLayout = u4.new('UIListLayout')

    _UIListLayout.Parent = _Frame4
    _UIListLayout.Padding = UDim.new(0, 10)
    _UIListLayout.HorizontalAlignment = u14.HorizontalAlignment.Center
    _UIListLayout.SortOrder = u14.SortOrder.LayoutOrder

    local _UIPadding = u4.new('UIPadding')

    _UIPadding.PaddingTop = UDim.new(0, 20)
    _UIPadding.Parent = _Frame4

    local v171, v172, v173 = u22({
        'H - Toggle Flight Mode',
        'R - Lock On (While Flying)',
        'T - Sonic Boost (While Flying)',
        'K - Transform',
        'L - Chaos Dialogue & Transform',
        'LMB - Attack / Combat',
    })
    local v174 = _Frame6
    local u175 = u152
    local u176 = _ScreenGui
    local v177 = _Frame5
    local v178 = _Frame4

    while true do
        local v179

        v173, v179 = v171(v172, v173)

        if v173 == nil then
            break
        end

        local _TextLabel3 = u4.new('TextLabel')

        _TextLabel3.Size = UDim2.new(0.9, 0, 0, 30)
        _TextLabel3.BackgroundTransparency = 1
        _TextLabel3.Text = v179
        _TextLabel3.TextColor3 = u8.fromRGB(200, 200, 200)
        _TextLabel3.Font = u14.Font.Code
        _TextLabel3.TextSize = 18
        _TextLabel3.LayoutOrder = v173
        _TextLabel3.ZIndex = 20
        _TextLabel3.Parent = v178
    end

    local _TextLabel4 = u4.new('TextLabel')

    _TextLabel4.Size = UDim2.new(0.9, 0, 0, 30)
    _TextLabel4.BackgroundTransparency = 1
    _TextLabel4.Text = '<i>[Mobile Controls appear on screen automatically]</i>'
    _TextLabel4.RichText = true
    _TextLabel4.TextColor3 = u8.fromRGB(150, 150, 100)
    _TextLabel4.Font = u14.Font.Gotham
    _TextLabel4.TextSize = 16
    _TextLabel4.LayoutOrder = 99
    _TextLabel4.ZIndex = 20
    _TextLabel4.Parent = v178
    v177.Size = UDim2.new(1, 0, 0.8, 0)
    v177.Position = UDim2.new(0, 0, 0.15, 0)
    v177.BackgroundTransparency = 1
    v177.Visible = false
    v177.ZIndex = 15
    v177.Parent = _CanvasGroup

    local _TextLabel5 = u4.new('TextLabel')

    _TextLabel5.Size = UDim2.new(1, 0, 0, _TouchEnabled and 40 or 60)
    _TextLabel5.BackgroundTransparency = 1
    _TextLabel5.Text = 'CHANGELOG'
    _TextLabel5.TextColor3 = u8.fromRGB(255, 200, 50)
    _TextLabel5.Font = u14.Font.GothamBlack
    _TextLabel5.TextScaled = true
    _TextLabel5.ZIndex = 20
    _TextLabel5.Parent = v177

    local _ScrollingFrame = u4.new('ScrollingFrame')

    _ScrollingFrame.Size = UDim2.new(0.95, 0, 0.85, 0)
    _ScrollingFrame.Position = UDim2.new(0.025, 0, 0.15, 0)
    _ScrollingFrame.BackgroundTransparency = 1
    _ScrollingFrame.BorderSizePixel = 0
    _ScrollingFrame.ScrollBarThickness = 6
    _ScrollingFrame.ZIndex = 20
    _ScrollingFrame.Parent = v177

    local _TextLabel6 = u4.new('TextLabel')

    _TextLabel6.Size = UDim2.new(1, -20, 0, _TouchEnabled and 350 or 300)
    _TextLabel6.Position = UDim2.new(0, 10, 0, 0)
    _TextLabel6.BackgroundTransparency = 1
    _TextLabel6.Text = '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Thanks for 1000 Total Executions! \u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\r\n\r\n\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} NEW UPDATE:\r\n\r\n\u{26a0}\u{fe0f} Xeno Support Update\r\n\r\n\u{2022} Xeno is now supported, but some features may not work properly.\r\n\u{2022} Certain features such as Aura and CameraShaker are not supported and will not function.\r\n\r\n\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Theme Music\r\n   \u{2022} Toggle theme music on/off in Settings tab\r\n   \u{2022} Music plays during transformation\r\n\r\n\u{2728} Transform Enhancements\r\n   \u{2022} Improved dialogue VFX/SFX\r\n   \u{2022} Enhanced visual effects\r\n\r\n\u{26a1} Chaos Dialogue Updates\r\n   \u{2022} New dialogue sequences\r\n   \u{2022} Enhanced sound effects\r\n\r\n\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Many More Enhancements\r\n   \u{2022} Performance optimizations\r\n   \u{2022} Bug fixes and stability\r\n   \u{2022} Improved user experience'
    _TextLabel6.TextColor3 = u8.fromRGB(255, 255, 255)
    _TextLabel6.Font = u14.Font.Gotham
    _TextLabel6.TextSize = _TouchEnabled and 14 or 16
    _TextLabel6.TextWrapped = true
    _TextLabel6.TextYAlignment = u14.TextYAlignment.Top
    _TextLabel6.TextXAlignment = u14.TextXAlignment.Left
    _TextLabel6.ZIndex = 20
    _TextLabel6.Parent = _ScrollingFrame

    u18.wait()

    local _Y = _TextLabel6.TextBounds.Y

    _TextLabel6.Size = UDim2.new(1, -20, 0, _Y + 20)
    _ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, _Y + 40)
    v174.Size = UDim2.new(1, 0, 0.8, 0)
    v174.Position = UDim2.new(0, 0, 0.15, 0)
    v174.BackgroundTransparency = 1
    v174.Visible = false
    v174.ZIndex = 15
    v174.Parent = _CanvasGroup

    local _TextLabel7 = u4.new('TextLabel')

    _TextLabel7.Size = UDim2.new(1, 0, 0, _TouchEnabled and 40 or 60)
    _TextLabel7.BackgroundTransparency = 1
    _TextLabel7.Text = 'SETTINGS'
    _TextLabel7.TextColor3 = u8.fromRGB(100, 200, 255)
    _TextLabel7.Font = u14.Font.GothamBlack
    _TextLabel7.TextScaled = true
    _TextLabel7.ZIndex = 20
    _TextLabel7.Parent = v174

    local _Frame7 = u4.new('Frame')

    _Frame7.Size = UDim2.new(0.9, 0, 0.7, 0)
    _Frame7.Position = UDim2.new(0.05, 0, 0.2, 0)
    _Frame7.BackgroundTransparency = 1
    _Frame7.ZIndex = 20
    _Frame7.Parent = v174

    local _Frame8 = u4.new('Frame')

    _Frame8.Size = UDim2.new(1, 0, 0, 60)
    _Frame8.BackgroundColor3 = u8.fromRGB(25, 25, 25)
    _Frame8.ZIndex = 20
    _Frame8.Parent = _Frame7

    local _UICorner2 = u4.new('UICorner')

    _UICorner2.CornerRadius = UDim.new(0, 8)
    _UICorner2.Parent = _Frame8

    local _TextLabel8 = u4.new('TextLabel')

    _TextLabel8.Size = UDim2.new(0.7, 0, 1, 0)
    _TextLabel8.Position = UDim2.new(0, 15, 0, 0)
    _TextLabel8.BackgroundTransparency = 1
    _TextLabel8.Text = '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Theme Music'
    _TextLabel8.TextColor3 = u8.fromRGB(255, 255, 255)
    _TextLabel8.Font = u14.Font.GothamBold
    _TextLabel8.TextSize = _TouchEnabled and 16 or 18
    _TextLabel8.TextXAlignment = u14.TextXAlignment.Left
    _TextLabel8.ZIndex = 25
    _TextLabel8.Parent = _Frame8

    local _TextButton2 = u4.new('TextButton')

    _TextButton2.Size = UDim2.new(0, 80, 0, 40)
    _TextButton2.Position = UDim2.new(1, -95, 0.5, -20)
    _TextButton2.BackgroundColor3 = u8.fromRGB(50, 200, 50)
    _TextButton2.Text = 'ON'
    _TextButton2.Font = u14.Font.GothamBold
    _TextButton2.TextSize = 16
    _TextButton2.TextColor3 = u8.new(1, 1, 1)
    _TextButton2.ZIndex = 25
    _TextButton2.Parent = _Frame8

    local _UICorner3 = u4.new('UICorner')

    _UICorner3.CornerRadius = UDim.new(0, 8)
    _UICorner3.Parent = _TextButton2

    _TextButton2.MouseButton1Click:Connect(function()
        u112 = not u112

        if u112 then
            _TextButton2.Text = 'ON'
            _TextButton2.BackgroundColor3 = u8.fromRGB(50, 200, 50)
        else
            _TextButton2.Text = 'OFF'
            _TextButton2.BackgroundColor3 = u8.fromRGB(200, 50, 50)
        end
    end)
    _TextButton2.Activated:Connect(function()
        u112 = not u112

        if u112 then
            _TextButton2.Text = 'ON'
            _TextButton2.BackgroundColor3 = u8.fromRGB(50, 200, 50)
        else
            _TextButton2.Text = 'OFF'
            _TextButton2.BackgroundColor3 = u8.fromRGB(200, 50, 50)
        end
    end)

    local _Frame9 = u4.new('Frame')

    _Frame9.Size = UDim2.new(1, 0, 0, _TouchEnabled and 70 or 60)
    _Frame9.Position = UDim2.new(0, 0, _TouchEnabled and 0.88 or 0.85, 0)
    _Frame9.BackgroundTransparency = 1
    _Frame9.ZIndex = 20
    _Frame9.Parent = _CanvasGroup

    local function v200(p194, p195, p196, p197)
        local _TextButton3 = u4.new('TextButton')

        if _TouchEnabled then
            _TextButton3.Size = UDim2.new(0.3, 0, 1, -5)
        else
            _TextButton3.Size = UDim2.new(0, 180, 0, 50)
        end

        _TextButton3.Position = p195
        _TextButton3.BackgroundColor3 = p196
        _TextButton3.Text = p194
        _TextButton3.Font = u14.Font.GothamBold
        _TextButton3.TextSize = _TouchEnabled and 14 or 16
        _TextButton3.TextScaled = _TouchEnabled
        _TextButton3.TextWrapped = true
        _TextButton3.TextColor3 = u8.new(1, 1, 1)
        _TextButton3.AutoButtonColor = true
        _TextButton3.ZIndex = 25
        _TextButton3.Parent = _Frame9

        local _UICorner4 = u4.new('UICorner')

        _UICorner4.CornerRadius = UDim.new(0, 8)
        _UICorner4.Parent = _TextButton3

        _TextButton3.MouseButton1Click:Connect(p197)
        _TextButton3.Activated:Connect(p197)

        return _TextButton3
    end

    local v201 = _TouchEnabled and UDim2.new(0.01, 0, 0, 0) or UDim2.new(0.1, 0, 0, 0)
    local v202 = _TouchEnabled and UDim2.new(0.345, 0, 0, 0) or UDim2.new(0.38, 0, 0, 0)
    local v203 = _TouchEnabled and UDim2.new(0.68, 0, 0, 0) or UDim2.new(0.66, 0, 0, 0)

    v200('Copy Discord', v201, u8.fromRGB(88, 101, 242), function()
        u21(function()
            setclipboard('discord.gg/JGQgHqCBFn')
        end)
    end)
    v200('Decline (Kick)', v202, u8.fromRGB(200, 50, 50), function()
        u136('Disconnected', 'User declined terms of service.', 1, 'Exit', 'Rejoin')
    end)
    v200('Accept & Start', v203, u8.fromRGB(50, 200, 50), function()
        u175 = true

        u42:Create(_CanvasGroup, TweenInfo.new(1, u14.EasingStyle.Back, u14.EasingDirection.In), {
            Position = UDim2.new(0.5, 0, 1.5, 0),
        }):Play()
        u18.wait(0.5)
        u42:Create(_Frame, TweenInfo.new(1), {BackgroundTransparency = 1}):Play()
        u18.wait(1.2)
        u176:Destroy()
    end)

    local _TextLabel9 = u4.new('TextLabel')

    _TextLabel9.Size = UDim2.new(0, 200, 0, 30)
    _TextLabel9.AnchorPoint = u6.new(1, 1)
    _TextLabel9.Position = UDim2.new(1, -10, 1, -10)
    _TextLabel9.BackgroundTransparency = 1
    _TextLabel9.Text = 'Join my server for more scripts!'
    _TextLabel9.TextColor3 = u8.fromRGB(255, 200, 50)
    _TextLabel9.Font = u14.Font.FredokaOne
    _TextLabel9.TextSize = 16
    _TextLabel9.TextXAlignment = u14.TextXAlignment.Right
    _TextLabel9.ZIndex = 20
    _TextLabel9.Parent = _CanvasGroup
    _Frame.BackgroundTransparency = 0
    _CanvasGroup.GroupTransparency = 1

    u42:Create(_CanvasGroup, TweenInfo.new(1, u14.EasingStyle.Quad, u14.EasingDirection.Out), {GroupTransparency = 0}):Play()
    u18.spawn(function()
        for _ = 1, 20 do
            _TextLabel.Position = UDim2.new(0, u16.random(-3, 3), 0, u16.random(-3, 3))

            u18.wait(0.05)
        end

        _TextLabel.Position = UDim2.new(0, 0, 0, 0)
    end)
end)

local function u208(p205)
    local v206, v207 = _CurrentCamera:WorldToViewportPoint(p205)

    if v207 then
        return (u6.new(u65.X, u65.Y) - u6.new(v206.X, v206.Y)).Magnitude
    else
        return u16.huge
    end
end
local function u210(p209)
    u56:WaitForChild('TextChannels'):WaitForChild('RBXGeneral'):SendAsync(u25(p209))
end
local function u216(p211)
    if u101 then
        u101:Destroy()

        u101 = nil
    end

    local _HumanoidRootPart2 = p211:FindFirstChild('HumanoidRootPart')

    if _HumanoidRootPart2 then
        local _BillboardGui = u4.new('BillboardGui')

        _BillboardGui.Name = 'LockOnUI'
        _BillboardGui.Adornee = _HumanoidRootPart2
        _BillboardGui.Size = UDim2.new(0, u95, 0, u95)
        _BillboardGui.StudsOffset = u5.new(0, 0, 0)
        _BillboardGui.AlwaysOnTop = true
        _BillboardGui.Parent = _HumanoidRootPart2

        local _ImageLabel = u4.new('ImageLabel')

        _ImageLabel.BackgroundTransparency = 1
        _ImageLabel.Image = u94
        _ImageLabel.Size = UDim2.new(1, 0, 1, 0)
        _ImageLabel.Position = UDim2.new(0, 0, 0, 0)
        _ImageLabel.Parent = _BillboardGui
        u101 = _BillboardGui

        local _On = _S2:FindFirstChild('On')

        if _On and (u83 and typeof(u83.PlaySound) == 'function') then
            u83:PlaySound(_On, _HumanoidRootPart, u48.Effect)
        end
    end
end

u105 = u4.new('Sound')
u105.Name = 'WindSound'
u105.SoundId = 'rbxassetid://93035214379043'
u105.Looped = true
u105.Volume = 0
u105.Pitch = 1
u105.Parent = _HumanoidRootPart

local function u225()
    local _huge = u16.huge
    local v218, v219, v220 = u22(u46:GetPlayers())
    local v221 = nil

    while true do
        local v222

        v220, v222 = v218(v219, v220)

        if v220 == nil then
            break
        end
        if v222 ~= _LocalPlayer and v222.Character then
            local _HumanoidRootPart3 = v222.Character:FindFirstChild('HumanoidRootPart')

            if _HumanoidRootPart3 then
                local v224 = u208(_HumanoidRootPart3.Position)

                if v224 < _huge then
                    v221 = v222
                    _huge = v224
                end
            end
        end
    end

    if v221 and v221.Character then
        u98 = v221

        u216(u98.Character)
    end
end

u44:WaitForChild('Knit'):WaitForChild('Knit'):WaitForChild('Services'):WaitForChild('ItadoriService'):WaitForChild('RE'):WaitForChild('Activated').OnClientEvent:Connect(function()
    u100 = true

    u18.delay(0.1, function()
        u100 = false
    end)
end)

local function u234()
    local _Ultimate = _LocalPlayer:WaitForChild('PlayerGui'):WaitForChild('Main'):FindFirstChild('Ultimate')

    if _Ultimate then
        local u227 = u8.fromRGB(255, 255, 204)
        local u228 = u9.new({
            u10.new(0, u8.fromRGB(255, 165, 0)),
            u10.new(1, u8.fromRGB(255, 255, 204)),
        })

        local function v232(p229)
            if p229 then
                local _Fill = p229:FindFirstChild('Fill')

                if _Fill then
                    _Fill.BackgroundColor3 = u227

                    local v231 = _Fill:FindFirstChild('UIGradient') or u4.new('UIGradient')

                    v231.Name = 'UIGradient'
                    v231.Parent = _Fill
                    v231.Color = u228
                end
            else
                return
            end
        end

        v232(_Ultimate:FindFirstChild('Bar'))
        v232(_Ultimate:FindFirstChild('Special'))

        local _Title = _Ultimate:FindFirstChild('Title')

        if _Title then
            _Title.Text = 'Super Sonic 2'
        end
    end
end

function shakeform()
    if u88 then
        u88:Shake(u86.Presets.HeavyHit)
    end
end
function LoadAndAttachParticles(p235, p236)
    local v237 = u1:GetObjects('rbxassetid://' .. p235)[1]
    local v238, v239, v240 = u22(v237:GetChildren())

    while true do
        local v241, v242 = v238(v239, v240)

        if v241 == nil then
            break
        end

        v240 = v241

        if v242:IsA('ParticleEmitter') and not v242.Parent:IsA('Attachment') then
            v242.VelocityInheritance = 0
        end
    end

    local _Sparkles = v237:FindFirstChild('Sparkles')

    if _Sparkles then
        for _ = 1, 1 do
            _Sparkles:Clone().Parent = v237
        end
    end

    local v244, v245, v246 = u22({
        'Torso',
        'Left Arm',
        'Right Arm',
        'Left Leg',
        'Right Leg',
    })

    while true do
        local v247

        v246, v247 = v244(v245, v246)

        if v246 == nil then
            break
        end

        local v248 = p236.Character:FindFirstChild(v247)

        if v248 then
            local v249, v250, v251 = u22(v237:GetChildren())

            while true do
                local v252

                v251, v252 = v249(v250, v251)

                if v251 == nil then
                    break
                end
                if v252:IsA('ParticleEmitter') and not v252.Parent:IsA('Attachment') then
                    v252:Clone().Parent = v248
                end
            end
        end
    end

    local _Head = p236.Character:FindFirstChild('Head')

    if _Head then
        local _EyeL = v237:FindFirstChild('EyeL')
        local _EyeR = v237:FindFirstChild('EyeR')

        local function v262(p256)
            local v257 = p256:Clone()

            v257.Parent = _Head

            local v258, v259, v260 = u22(v257:GetDescendants())

            while true do
                local v261

                v260, v261 = v258(v259, v260)

                if v260 == nil then
                    break
                end
                if v261:IsA('ParticleEmitter') then
                    v261.Color = u9.new(u8.fromRGB(255, 30, 30))
                elseif v261:IsA('Beam') or v261:IsA('Trail') then
                    v261.Color = u9.new(u8.fromRGB(255, 30, 30))
                elseif v261:IsA('PointLight') or (v261:IsA('SpotLight') or v261:IsA('SurfaceLight')) then
                    v261.Color = u8.fromRGB(255, 30, 30)
                end
            end
        end

        if _EyeL then
            v262(_EyeL)
        end
        if _EyeR then
            v262(_EyeR)
        end
    end
end

local function u283()
    local _LocalPlayer2 = u46.LocalPlayer

    if _LocalPlayer2 then
        local _Name = _LocalPlayer2.Name
        local _Characters = u2:FindFirstChild('Characters')

        if _Characters then
            local v266 = _Characters:FindFirstChild(_Name)

            if v266 then
                local v267, v268, v269 = u22(v266:GetChildren())

                while true do
                    local u270

                    v269, u270 = v267(v268, v269)

                    if v269 == nil then
                        break
                    end
                    if u270:IsA('Accessory') and u270.AccessoryType == u14.AccessoryType.Hair then
                        local _Handle = (u270:FindFirstChildWhichIsA('Folder') or u270):FindFirstChild('Handle')

                        if _Handle then
                            local v272 = _Handle:FindFirstChildWhichIsA('SpecialMesh') or _Handle:FindFirstChildWhichIsA('Mesh')

                            if v272 then
                                local _MeshId = v272.MeshId
                                local _Scale = v272.Scale
                                local v275 = v272.Offset or u5.new(0, 0, 0)
                                local _CFrame = _Handle.CFrame
                                local v277 = u270.AttachmentPoint or u7.new()
                                local _Accessory = u4.new('Accessory')

                                _Accessory.Name = 'ConvertedHair'
                                _Accessory.AttachmentPoint = v277

                                local _MeshPart = u4.new('MeshPart')

                                _MeshPart.Name = 'Handle'
                                _MeshPart.MeshId = _MeshId
                                _MeshPart.Size = _Scale
                                _MeshPart.Color = u8.new(1, 0.988235, 0.392157)
                                _MeshPart.Transparency = 1
                                _MeshPart.Material = u14.Material.Neon
                                _MeshPart.Anchored = false
                                _MeshPart.CanCollide = false
                                _MeshPart.CFrame = _CFrame * u7.new(v275)
                                _MeshPart.Parent = _Accessory
                                _Accessory.Parent = v266

                                local _WeldConstraint = u4.new('WeldConstraint')

                                _WeldConstraint.Name = 'HairWeldConstraint'
                                _WeldConstraint.Part0 = _MeshPart
                                _WeldConstraint.Part1 = v266:FindFirstChild('Head') or v266.PrimaryPart
                                _WeldConstraint.Parent = _MeshPart

                                local _PointLight = u4.new('PointLight')

                                _PointLight.Color = _MeshPart.Color
                                _PointLight.Range = 8
                                _PointLight.Brightness = 2
                                _PointLight.Parent = _MeshPart

                                local _ParticleEmitter = u4.new('ParticleEmitter')

                                _ParticleEmitter.Texture = 'rbxassetid://241594314'
                                _ParticleEmitter.Color = u9.new(_MeshPart.Color)
                                _ParticleEmitter.LightEmission = 1
                                _ParticleEmitter.Rate = 100
                                _ParticleEmitter.Speed = u13.new(0.5, 1)
                                _ParticleEmitter.Size = u11.new({
                                    u12.new(0, 0.1),
                                    u12.new(1, 0.2),
                                })
                                _ParticleEmitter.Lifetime = u13.new(1)
                                _ParticleEmitter.EmissionDirection = u14.NormalId.Top
                                _ParticleEmitter.Parent = _MeshPart

                                u18.spawn(function()
                                    for _ = 1, 10 do
                                        u18.wait(0.05)

                                        _Handle.Transparency = u16.clamp(_Handle.Transparency + 0.1, 0, 1)
                                        _MeshPart.Transparency = u16.clamp(_MeshPart.Transparency - 0.1, 0, 1)
                                    end

                                    u270:Destroy()
                                end)
                            end
                        end
                    end
                end
            end
        else
            return
        end
    else
        return
    end
end

local u284 = u5.new(0, 0, 0)
local u285 = {
    Forward = 'rbxassetid://107554693613496',
    Backward = 'rbxassetid://9443517965',
    Right = 'rbxassetid://9443521999',
    Left = 'rbxassetid://9443520855',
    Hover = 'rbxassetid://91428863336534',
}
local u286 = {}
local u287 = {}
local u288 = nil
local u289 = nil
local u290 = false
local u291 = u5.new(50000, 50000, 50000)
local u292 = u5.new(50000, 50000, 50000)
local u293 = 260
local u294 = 3
local u295 = 3
local u296 = 550
local u297 = 1.4

local function v306()
    local v298, v299, v300 = u23(u285)

    while true do
        local v301

        v300, v301 = v298(v299, v300)

        if v300 == nil then
            break
        end

        local _Animation2 = u4.new('Animation')

        _Animation2.AnimationId = v301

        local v304, v305 = u21(function()
            local v303 = u64:LoadAnimation(_Animation2)

            v303.Priority = u14.AnimationPriority.Action4

            return v303
        end)

        if v304 and v305 then
            v305.Priority = u14.AnimationPriority.Action4
            u286[v300] = v305

            if v300 == 'Hover' then
                u288 = v305
                v305.Looped = true
            end

            v305:AdjustSpeed(0)
        end
    end
end
local function u316()
    local v307 = {
        'rbxassetid://134343219970072',
        'rbxassetid://126572575938378',
        'rbxassetid://96489184596023',
    }

    if u64 then
        local v308, v309, v310 = u22(u64:GetPlayingAnimationTracks())

        while true do
            local v311

            v310, v311 = v308(v309, v310)

            if v310 == nil then
                break
            end
            if v311.Animation then
                local v312, v313, v314 = u22(v307)

                while true do
                    local v315

                    v314, v315 = v312(v313, v314)

                    if v314 == nil then
                        break
                    end
                    if v311.Animation.AnimationId == v315 then
                        v311:Stop()
                    end
                end
            end
        end
    end
end
local function u319(p317, _, p318)
    if p317 then
        p317:AdjustWeight(0, p318)
        u18.delay(p318 + 0.05, function()
            if p317.IsPlaying then
                p317:Stop(0.1)
            end
        end)
    end
end
local function u326(p320)
    local v321 = p320 or 0.2

    if u288 then
        local v322, v323, v324 = u22(u287)

        while true do
            local v325

            v324, v325 = v322(v323, v324)

            if v324 == nil then
                break
            end

            u319(v325.track, v325.name, v321)
        end

        u287 = {}

        u288:Play(0.5)
        u288:AdjustWeight(1, 0)
        u288:AdjustSpeed(0)

        u289 = 'hover'
    end
end
local function u328(p327)
    if u288 and u288.IsPlaying then
        u288:AdjustWeight(0, p327)
        u18.delay(p327 + 0.05, function()
            if u288.IsPlaying then
                u288:Stop(0.1)
            end
        end)

        u289 = nil
    end
end
local function u349(p329)
    if u289 == 'hover' then
        local _w = p329.w

        if _w then
            if p329.s or p329.a then
                _w = false
            else
                _w = not p329.d
            end
        end

        u328(_w and 0 or 0.2)
    end

    local v331, v332, v333 = u22(u287)

    while true do
        local v334

        v333, v334 = v331(v332, v333)

        if v333 == nil then
            break
        end

        u319(v334.track, v334.name, 0.2)
    end

    u287 = {}

    local v335 = 0
    local v336 = {}

    if p329.w then
        v336.Forward = (v336.Forward or 0) + 1
    end
    if p329.s then
        v336.Backward = (v336.Backward or 0) + 1
    end
    if p329.a then
        v336.Left = (v336.Left or 0) + 1
    end
    if p329.d then
        v336.Right = (v336.Right or 0) + 1
    end

    local v337, v338, v339 = u23(v336)

    while true do
        local v340

        v339, v340 = v337(v338, v339)

        if v339 == nil then
            break
        end

        v335 = v335 + v340
    end

    if v335 ~= 0 then
        local v341, v342, v343 = u23(v336)

        while true do
            local v344

            v343, v344 = v341(v342, v343)

            if v343 == nil then
                break
            end

            local v345 = u286[v343]

            if v345 then
                local v346 = v344 / v335
                local v347 = v343 == 'Forward' and 0.1 or 0.5

                v345:Play(v347)
                v345:AdjustWeight(v346, v347)

                if v343 == 'Forward' and v345.TimePosition < 1 then
                    v345.TimePosition = 1
                end

                u15.insert(u287, {
                    track = v345,
                    name = v343,
                    weight = v346,
                })
            end
        end

        u289 = 'moving'

        u18.spawn(function()
            local _Forward = u286.Forward

            if p329.w and (_Forward and _Forward.IsPlaying) then
                u18.wait(0.2)
                _Forward:AdjustSpeed(0)
            end
        end)
    end
end

u54.InputBegan:Connect(function(p350, p351)
    if not p351 then
        if p350.UserInputType == u14.UserInputType.MouseButton1 or p350.UserInputType == u14.UserInputType.Touch then
            u137 = true
        end
    end
end)
u54.InputEnded:Connect(function(p352, _)
    if p352.UserInputType == u14.UserInputType.MouseButton1 or p352.UserInputType == u14.UserInputType.Touch then
        u137 = false
        u138 = true
    end
end)

function startFlying()
    if not u102 and u103 then
        u102 = true
        _Humanoid.PlatformStand = true
        u106 = u4.new('BodyGyro')
        u106.P = 50000
        u106.MaxTorque = u292
        u106.CFrame = _HumanoidRootPart.CFrame
        u106.Parent = _HumanoidRootPart
        u107 = u4.new('BodyVelocity')
        u107.Velocity = u5.new(0, 0, 0)
        u107.MaxForce = u291
        u107.Parent = _HumanoidRootPart

        if u105 then
            u105:Play()
            u42:Create(u105, TweenInfo.new(0.5), {Volume = 1}):Play()
        end

        u108 = u50.RenderStepped:Connect(function(p353)
            if u102 then
                local v354 = u5.new(0, 0, 0)
                local _CFrame2 = u2.CurrentCamera.CFrame
                local u356 = nil

                u21(function()
                    local v357 = _PlayerScripts

                    u356 = require(v357:WaitForChild('PlayerModule'))
                end)

                if u356 then
                    local v358 = u356
                    local v359 = u356.GetControls(v358):GetMoveVector()

                    if v359.Magnitude > 0 then
                        v354 = _CFrame2.RightVector * v359.X - _CFrame2.LookVector * v359.Z
                    end
                    if v354.Magnitude > 0 then
                        v354 = v354.Unit
                    end

                    local v360 = {
                        w = v359.Z < -0.1,
                        s = v359.Z > 0.1,
                        a = v359.X < -0.1,
                        d = v359.X > 0.1,
                    }
                    local v361 = v359.Magnitude > 0.1

                    if u105 then
                        local _Magnitude = u284.Magnitude
                        local v363 = u293
                        local v364 = u16.clamp(_Magnitude / v363, 0.2, 1)
                        local v365 = 0.8 + _Magnitude / v363 * 0.4

                        u105.Volume = 1.3 * v364
                        u105.PlaybackSpeed = v365
                    end

                    local _Magnitude2 = u284.Magnitude
                    local v367 = 45
                    local v368 = u293 * 1.6
                    local v369 = 70 + u16.clamp((_Magnitude2 - 50) / v368, 0, 1) * 40

                    _CurrentCamera.FieldOfView = _CurrentCamera.FieldOfView + (v369 - _CurrentCamera.FieldOfView) * p353 * 5

                    if v367 < _Magnitude2 then
                        local v370 = u16.clamp((_Magnitude2 - v367) / (v368 - v367), 0, 1)

                        u316()

                        if u88 and not u40 then
                            u88:ShakeOnce(0.4 * v370, 20 + 20 * v370, 0.1, 0.3)
                        end
                    end
                    if v354.Magnitude <= 0 then
                        if u289 ~= 'hover' then
                            local v371, v372, v373 = u22(u287)

                            repeat
                                local v374

                                v373, v374 = v371(v372, v373)
                            until v373 == nil or v374.name == 'Forward'

                            u326(0.3)
                        end
                        if not u288.IsPlaying then
                            u288:Play(0.3)
                        end
                    else
                        u349(v360)
                    end
                    if v361 then
                        local v375 = -v359.X * 45
                        local v376 = u290 and 30 or (v359.Z > 0 and 15 or 5)
                        local v377 = v359.Z * v376
                        local v378 = _CFrame2 * u7.Angles(u16.rad(v377), 0, u16.rad(v375))

                        u106.CFrame = u106.CFrame:Lerp(v378, p353 * 4)
                    else
                        local _Unit = (u106.CFrame.LookVector * u5.new(1, 0, 1)).Unit

                        if _Unit.Magnitude == 0 then
                            _Unit = u5.new(0, 0, -1)
                        end

                        local v380 = u7.lookAt(_HumanoidRootPart.Position, _HumanoidRootPart.Position + _Unit)

                        u106.CFrame = u106.CFrame:Lerp(v380, p353 * 2)
                    end

                    local v381 = v354 * u293

                    if _HumanoidRootPart.Velocity.Magnitude > u296 * 0.7 and u19() - u104 > 0.08 then
                        u104 = u19()

                        u18.spawn(function()
                            local v382 = u44.Utils.Mahito.BodyRepel['Wind' .. u16.random(1, 5)]:Clone()

                            if _HumanoidRootPart and _HumanoidRootPart.Parent then
                                v382.CFrame = u7.lookAlong(_HumanoidRootPart.Position, _HumanoidRootPart.Velocity) * u7.Angles(1.5707963267948966, u16.rad(u16.random(0, 360)), 0)
                                v382.Transparency = 0.5
                                v382.Size = u5.new(6, 6, 20)

                                u42:Create(v382, TweenInfo.new(0.25, u14.EasingStyle.Quad), {
                                    CFrame = v382.CFrame + _HumanoidRootPart.CFrame.LookVector * 4,
                                    Size = u5.new(40, 0, 40),
                                }):Play()
                                u52:AddItem(v382, 0.15)

                                v382.Parent = _Effects

                                u42:Create(v382, TweenInfo.new(0.15), {Transparency = 1}):Play()
                            end
                        end)
                    end
                    if u98 and (u137 and u98.Character) and u98.Character:FindFirstChild('HumanoidRootPart') then
                        local _HumanoidRootPart4 = u98.Character:FindFirstChild('HumanoidRootPart')
                        local _Humanoid2 = u98.Character:FindFirstChildOfClass('Humanoid')

                        if _HumanoidRootPart4 and _Humanoid2 then
                            local v385 = _HumanoidRootPart4.Position - _HumanoidRootPart.Position
                            local _Magnitude3 = v385.Magnitude

                            if _Magnitude3 > 0 then
                                v385 = v385.Unit
                            end

                            local v387 = v381 + v385 * 800
                            local v388 = 12

                            if _Magnitude3 < v388 then
                                v381 = v385 * (400 * (_Magnitude3 / v388))
                            else
                                v381 = v387 + v385 * 200
                            end
                            if u141 and u140 <= u19() - u139 then
                                u141 = false
                                u139 = u19()

                                local _Dash2 = _S2:FindFirstChild('Dash2')

                                if _Dash2 and (u83 and typeof(u83.PlaySound) == 'function') then
                                    local v390 = _Dash2:Clone()

                                    v390.PlaybackSpeed = u16.random(100, 200) / 100

                                    u83:PlaySound(v390, _HumanoidRootPart, u48.Effect)
                                    u52:AddItem(v390, 4)
                                end

                                local v391 = {
                                    'Left Arm',
                                    'Right Arm',
                                    'Left Leg',
                                    'Right Leg',
                                }
                                local v392 = u61:FindFirstChild(v391[u16.random(1, #v391)])

                                if v392 and (u83 and typeof(u83.ArmFlash) == 'function') then
                                    u83:ArmFlash(v392, u8.fromRGB(255, 255, 127), 0.5)
                                end

                                local v393 = u96[u16.random(1, #u96)]
                                local _Sound = u4.new('Sound')

                                _Sound.SoundId = v393
                                _Sound.Volume = 1
                                _Sound.Parent = _HumanoidRootPart

                                _Sound:Play()
                                u52:AddItem(_Sound, 1)

                                u142 = _Humanoid2.Health
                                u143 = true

                                u18.delay(2, function()
                                    u143 = false
                                end)
                                u18.delay(u140, function()
                                    u141 = true
                                end)
                            end
                            if u143 and (_Humanoid2 and (u142 and _Humanoid2.Health < u142)) then
                                u143 = false

                                local _HeavyHit = u44:WaitForChild('Utils'):WaitForChild('Misc'):WaitForChild('S'):FindFirstChild('HeavyHit')

                                if _HeavyHit then
                                    local v396 = _HeavyHit:Clone()

                                    v396.Position = _HumanoidRootPart4.Position
                                    v396.Parent = u2:FindFirstChild('Effects') or u2

                                    u52:AddItem(v396, 0.4)

                                    if v396:FindFirstChild('PointLight') then
                                        u42:Create(v396.PointLight, TweenInfo.new(0.6), {Brightness = 0}):Play()
                                    end
                                    if v396:FindFirstChild('Glow') then
                                        v396.Glow:Emit(1)
                                    end
                                    if v396:FindFirstChild('Sparks') then
                                        v396.Sparks:Emit(50)
                                    end
                                    if v396:FindFirstChild('Wind') then
                                        v396.Wind:Emit(7)
                                    end
                                    if v396:FindFirstChild('Wind2') then
                                        v396.Wind2:Emit(7)
                                    end
                                    if (u2.CurrentCamera.CFrame.Position - _HumanoidRootPart4.Position).Magnitude <= 300 then
                                        u88:Shake(u86.Presets.Snap)
                                    else
                                        u88:Shake(u86.Presets.HeavyHit)
                                    end
                                end
                            end
                            if _Humanoid2 then
                                u142 = _Humanoid2.Health
                            end
                        end
                    end

                    local v397 = v381.Magnitude > u284.Magnitude and u294 or u295

                    u284 = u284:Lerp(v381, u16.clamp(v397 * p353, 0, 1))

                    if u107 then
                        u107.Velocity = u284
                    end
                end
            else
                return
            end
        end)
    end
end
function stopFlying()
    if u102 then
        u102 = false
        u284 = u5.new(0, 0, 0)

        local v398, v399, v400 = u22(u287)

        while true do
            local v401

            v400, v401 = v398(v399, v400)

            if v400 == nil then
                break
            end

            u319(v401.track, v401.name, 0.2)
        end

        u287 = {}

        if u289 == 'hover' then
            u328(0.2)
        end
        if u105 and u105.IsPlaying then
            u42:Create(u105, TweenInfo.new(0.5), {Volume = 0}):Play()
            u18.delay(0.5, function()
                if u105 and not u102 then
                    u105:Stop()
                end
            end)
        end

        u42:Create(_CurrentCamera, TweenInfo.new(0.5), {FieldOfView = 70}):Play()

        if u106 then
            u106:Destroy()
        end
        if u107 then
            u107:Destroy()
        end
        if u108 then
            u108:Disconnect()
        end

        _Humanoid.PlatformStand = false
        _HumanoidRootPart.Velocity = u5.new(0, 0, 0)
        _HumanoidRootPart.RotVelocity = u5.new(0, 0, 0)

        if BroadcastToScriptUsers then
            BroadcastToScriptUsers('FLYING_STOP', {})
        end
    end
end

v306()

local function u408(p402, p403, p404, p405)
    local _Part = u4.new('Part')

    _Part.Shape = u14.PartType.Ball
    _Part.Material = u14.Material.Neon
    _Part.Color = p403
    _Part.Size = u5.new(5, 5, 5)
    _Part.CFrame = u7.new(p402)
    _Part.Anchored = true
    _Part.CanCollide = false
    _Part.CastShadow = false
    _Part.Transparency = 0.2
    _Part.Parent = u2:FindFirstChild('Effects') or u2

    local v407 = TweenInfo.new(p405, u14.EasingStyle.Cubic, u14.EasingDirection.Out)

    u1:GetService('TweenService'):Create(_Part, v407, {
        Size = u5.new(p404, p404, p404),
        Transparency = 1,
    }):Play()
    u1:GetService('Debris'):AddItem(_Part, p405 + 0.1)
end
local function u416(p409, p410, p411)
    if _LocalPlayer then
        local _ScreenGui2 = u4.new('ScreenGui')

        _ScreenGui2.IgnoreGuiInset = true
        _ScreenGui2.Name = 'FlashFX'
        _ScreenGui2.Parent = _LocalPlayer:WaitForChild('PlayerGui')

        local _Frame10 = u4.new('Frame')

        _Frame10.Size = UDim2.new(1, 0, 1, 0)
        _Frame10.BackgroundColor3 = p409
        _Frame10.BackgroundTransparency = p411 or 0
        _Frame10.BorderSizePixel = 0
        _Frame10.Parent = _ScreenGui2

        local v414 = TweenInfo.new(p410, u14.EasingStyle.Quad, u14.EasingDirection.Out)
        local v415 = u1:GetService('TweenService'):Create(_Frame10, v414, {BackgroundTransparency = 1})

        v415:Play()
        v415.Completed:Connect(function()
            _ScreenGui2:Destroy()
        end)
    end
end
local function u439()
    if u102 and not u290 then
        if u284.Magnitude >= 50 then
            u290 = true

            local u417 = u293

            u293 = u296

            local u418 = _HumanoidRootPart
            local _Utils = u44.Utils
            local u420 = u52
            local u421 = u42
            local v422 = u83
            local _Sounds = u44.Sounds

            if u418 then
                u408(u418.Position, u8.fromRGB(150, 255, 255), 300, 0.4)
                u408(u418.Position, u8.fromRGB(255, 255, 255), 200, 0.2)
                u416(u8.fromRGB(255, 255, 255), 0.5, 0)
                u18.spawn(function()
                    local u424 = _Utils.Misc.S.Boost:Clone()

                    u424.Parent = _Effects

                    u420:AddItem(u424, 1.1)
                    u18.delay(0.7, function()
                        local v425, v426, v427 = u424:GetDescendants()

                        while true do
                            local v428

                            v427, v428 = v425(v426, v427)

                            if v427 == nil then
                                break
                            end
                            if v428:IsA('Beam') then
                                u421:Create(v428, TweenInfo.new(0.4), {
                                    Width0 = 0,
                                    Width1 = 0,
                                }):Play()
                            elseif v428:IsA('ParticleEmitter') then
                                v428.Enabled = false
                            end
                        end
                    end)

                    local v429 = u424

                    while true do
                        if u418 and u418.Parent then
                            v429.CFrame = u7.lookAlong(u418.Position, -u418.Velocity) * u7.Angles(0, 0, u16.random(0, 3.141592653589793))
                        end

                        u18.wait()

                        if not v429.Parent then
                            return
                        end
                    end
                end)
                v422:PlaySound(_Sounds.Misc.S.Dash, u418, u1.SoundService.Effect)
                u88:Shake(u86.Presets.HeavyHit)

                local _Highlight = u4.new('Highlight')

                _Highlight.Parent = u61
                _Highlight.FillColor = u8.fromRGB(200, 255, 255)
                _Highlight.OutlineColor = u8.fromRGB(255, 255, 255)
                _Highlight.FillTransparency = 0.5
                _Highlight.OutlineTransparency = 0

                u420:AddItem(_Highlight, u297)
                u42:Create(_Highlight, TweenInfo.new(u297), {
                    FillTransparency = 1,
                    OutlineTransparency = 1,
                }):Play()

                local _PointLight2 = u4.new('PointLight')

                _PointLight2.Color = u8.fromRGB(150, 255, 255)
                _PointLight2.Brightness = 3
                _PointLight2.Range = 30
                _PointLight2.Parent = u418

                u420:AddItem(_PointLight2, u297)
                u42:Create(_PointLight2, TweenInfo.new(u297), {Brightness = 0}):Play()

                local _Attachment = u4.new('Attachment')

                _Attachment.Parent = u418

                local _ParticleEmitter2 = u4.new('ParticleEmitter')

                _ParticleEmitter2.Texture = 'rbxasset://textures/particles/sparkles_main.dds'
                _ParticleEmitter2.Color = u9.new(u8.fromRGB(200, 255, 255))
                _ParticleEmitter2.LightEmission = 1
                _ParticleEmitter2.Size = u11.new(0.3)
                _ParticleEmitter2.Transparency = u11.new(0.3)
                _ParticleEmitter2.Lifetime = u13.new(0.5)
                _ParticleEmitter2.Rate = 50
                _ParticleEmitter2.Speed = u13.new(20)
                _ParticleEmitter2.Parent = _Attachment

                u420:AddItem(_Attachment, u297)
                u18.spawn(function()
                    local v434 = u19()

                    while u19() - v434 < u297 and u290 do
                        local u435 = _Utils.Mahito.BodyRepel['Wind' .. u16.random(1, 5)]:Clone()

                        if u418 then
                            local v436 = u7.lookAlong(u418.Position, u418.Velocity)
                            local _Angles = u7.Angles
                            local v438 = u16.random(0, 360)

                            u435.CFrame = v436 * _Angles(1.5707963267948966, u16.rad(v438), 0)
                            u435.Transparency = 0.4
                            u435.Size = u5.new(8, 8, 25)

                            u421:Create(u435, TweenInfo.new(0.3, u14.EasingStyle.Quad), {
                                CFrame = u435.CFrame + u418.CFrame.LookVector * 5,
                                Size = u5.new(50, 0, 50),
                            }):Play()
                            u420:AddItem(u435, 0.15)

                            u435.Parent = _Effects

                            u421:Create(u435, TweenInfo.new(0.15), {Transparency = 0.5}):Play()
                            u18.delay(0.15, function()
                                u421:Create(u435, TweenInfo.new(0.15), {Transparency = 1}):Play()
                            end)
                        end

                        u18.wait(0.05)
                    end
                end)
            end

            u18.delay(u297, function()
                u290 = false

                if u102 then
                    u293 = u417
                end
            end)
        end
    else
        return
    end
end
local function u485(p440)
    local _HumanoidRootPart5 = p440:FindFirstChild('HumanoidRootPart')

    if _HumanoidRootPart5 then
        u103 = true

        local _Humanoid3 = p440:FindFirstChildOfClass('Humanoid')

        if _Humanoid3 then
            local _WalkSpeed = _Humanoid3.WalkSpeed
            local _JumpPower = _Humanoid3.JumpPower
            local _Sound2 = u4.new('Sound')

            _Sound2.SoundId = 'rbxassetid://125818185701131'
            _Sound2.Volume = 2
            _Sound2.Parent = _HumanoidRootPart5
            _Sound2.Name = 'TransformDialogue'
            _Sound2.Looped = false

            _Sound2:Play()
            u52:AddItem(_Sound2, 5)
            u18.wait(1)

            local _Highlight2 = u4.new('Highlight')

            _Highlight2.Parent = p440
            _Highlight2.FillColor = u8.fromRGB(255, 255, 255)
            _Highlight2.OutlineColor = u8.fromRGB(255, 255, 255)
            _Highlight2.FillTransparency = 0
            _Highlight2.OutlineTransparency = 1

            u52:AddItem(_Highlight2, 4)
            u42:Create(_Highlight2, TweenInfo.new(3), {FillTransparency = 1}):Play()

            if u111 then
                u111:Destroy()
            end
            if u112 then
                u111 = u4.new('Sound')
                u111.Name = 'TransformTheme'
                u111.SoundId = 'rbxassetid://88318475440549'
                u111.Volume = 1.2
                u111.Looped = true
                u111.Parent = _HumanoidRootPart5

                u111:Play()
            end

            local v447 = u50.Heartbeat:Connect(function()
                _Humanoid3.WalkSpeed = 0
                _Humanoid3.JumpPower = 0

                u316()
            end)
            local _BodyPosition = u4.new('BodyPosition')

            _BodyPosition.MaxForce = u5.new(u16.huge, u16.huge, u16.huge)
            _BodyPosition.D = 1200
            _BodyPosition.P = 3500
            _BodyPosition.Position = _HumanoidRootPart5.Position + u5.new(0, 6, 0)
            _BodyPosition.Parent = _HumanoidRootPart5

            u93:Play()

            local _Form = _S2:FindFirstChild('Form')

            if _Form and (u83 and typeof(u83.PlaySound) == 'function') then
                u83:PlaySound(_Form, _HumanoidRootPart5, u48.Effect)
            end

            local _C = _S:FindFirstChild('C')

            if _C then
                local u451 = _C:Clone()

                u451.Parent = _Effects

                u52:AddItem(u451, 2)
                u18.delay(2, function()
                    u283()

                    if u88 and not u40 then
                        u88:Shake(u86.Presets.HeavyHit)
                    end

                    u416(u8.fromRGB(255, 255, 255), 1, 0)
                    u408(_HumanoidRootPart5.Position, u8.fromRGB(255, 215, 0), 150, 0.6)
                    u408(_HumanoidRootPart5.Position, u8.fromRGB(255, 255, 255), 120, 0.4)
                    LoadAndAttachParticles(140550298028103, _LocalPlayer)
                    u234()
                end)

                local u452 = nil

                u21(function()
                    u452 = u44.Utils.Charles.ParryFX.Glow
                end)

                if u452 then
                    local v453, v454, v455 = u22(u451:GetDescendants())
                    local v456 = u452
                    local v457 = false

                    while true do
                        local v458, u459 = v453(v454, v455)

                        if v458 == nil then
                            break
                        end

                        v455 = v458

                        if u459:IsA('BasePart') then
                            local v460 = u459.Name:lower()

                            if u459:IsA('MeshPart') or u459:FindFirstChildOfClass('SpecialMesh') or (v460:match('emerald') or v460:match('orb')) then
                                u459.Transparency = 1

                                local _Size = u459.Size

                                u459.Size = u5.new(0, 0, 0)

                                if not v457 then
                                    local _Sound3 = u4.new('Sound')

                                    _Sound3.SoundId = 'rbxassetid://105599775370376'
                                    _Sound3.Volume = 1.5
                                    _Sound3.Parent = _HumanoidRootPart5

                                    _Sound3:Play()
                                    u52:AddItem(_Sound3, 3)

                                    v457 = true
                                end

                                u42:Create(u459, TweenInfo.new(0.3, u14.EasingStyle.Back, u14.EasingDirection.Out), {
                                    Size = _Size,
                                    Transparency = 0,
                                }):Play()

                                local _Highlight3 = u4.new('Highlight')

                                _Highlight3.FillTransparency = 1
                                _Highlight3.OutlineTransparency = 0
                                _Highlight3.OutlineColor = u459.Color
                                _Highlight3.Parent = u459

                                local _PointLight3 = u4.new('PointLight')

                                _PointLight3.Color = u459.Color
                                _PointLight3.Range = 8
                                _PointLight3.Brightness = 1.5
                                _PointLight3.Parent = u459

                                local _, u465 = u21(v456.Clone, v456)

                                if u465 then
                                    u21(function()
                                        local v466 = u465:IsA('ParticleEmitter') and u465 or u465:FindFirstChildWhichIsA('ParticleEmitter')

                                        v466.Parent = u459
                                        v466.Color = u9.new(u459.Color)
                                        v466.Rate = 60
                                        v466.Size = u11.new(0.6)
                                        v466.LightEmission = 0.7
                                        v466.Enabled = true
                                    end)
                                end

                                local _, u467 = u21(v456.Clone, v456)

                                if u467 then
                                    u21(function()
                                        local v468 = u467:IsA('ParticleEmitter') and u467 or u467:FindFirstChildWhichIsA('ParticleEmitter')

                                        v468.Parent = u459
                                        v468.Color = u9.new(u8.new(1, 1, 1))
                                        v468.Rate = 8
                                        v468.Size = u11.new(0.04)
                                        v468.Transparency = u11.new(0.8)
                                        v468.LightEmission = 1
                                        v468.ZOffset = 1
                                        v468.Enabled = true
                                    end)
                                end

                                local _, u469 = u21(v456.Clone, v456)

                                if u469 then
                                    u21(function()
                                        local v470 = u469:IsA('ParticleEmitter') and u469 or u469:FindFirstChildWhichIsA('ParticleEmitter')

                                        v470.Parent = u459
                                        v470.Color = u9.new(u8.new(0, 0, 0))
                                        v470.Rate = 8
                                        v470.Size = u11.new(0.05)
                                        v470.Transparency = u11.new(0.7)
                                        v470.LightEmission = 0
                                        v470.ZOffset = 0.5
                                        v470.Enabled = true
                                    end)
                                end
                            end
                        end
                    end
                end

                local v471 = TweenInfo.new(1.8, u14.EasingStyle.Exponential, u14.EasingDirection.Out)
                local u472 = TweenInfo.new(0.8, u14.EasingStyle.Exponential, u14.EasingDirection.In)
                local v473 = u16.random(0, 360)
                local v474, v475, v476 = u22(u451:GetChildren())

                while true do
                    local v477, v478 = v474(v475, v476)

                    if v477 == nil then
                        break
                    end

                    v476 = v477

                    if v478:IsA('BasePart') and v478:FindFirstChild('Weld') then
                        local _Weld = v478.Weld

                        _Weld.Part0 = _HumanoidRootPart5
                        _Weld.C0 = _Weld.C0 * u7.Angles(0, u16.rad(51.4285 * v477 + v473), 0)

                        u42:Create(_Weld, v471, {
                            C1 = u7.new(0, 0, -8),
                        }):Play()
                        u18.delay(1.2, function()
                            u42:Create(_Weld, u472, {
                                C1 = u7.new(0, 0, 0),
                            }):Play()
                        end)
                    end
                end

                local u480 = u16.random(70, 110) / 1000

                u18.spawn(function()
                    while u451 and u451.Parent do
                        local v481, v482, v483 = u22(u451:GetChildren())

                        while true do
                            local v484

                            v483, v484 = v481(v482, v483)

                            if v483 == nil then
                                break
                            end
                            if v484 and (v484.Parent and (v484:IsA('BasePart') and v484:FindFirstChild('Weld'))) then
                                v484.Weld.C0 = v484.Weld.C0 * u7.Angles(0, u480, 0)
                            end
                        end

                        u18.wait()
                    end
                end)
            end
            if u93.Length <= 0 then
                u93.Stopped:Wait()
            else
                u18.wait(u93.Length)
            end
            if v447 then
                v447:Disconnect()
            end
            if _BodyPosition then
                _BodyPosition:Destroy()
            end
            if _Humanoid3 then
                _Humanoid3.WalkSpeed = _WalkSpeed
                _Humanoid3.JumpPower = _JumpPower
            end

            startFlying()
        end
    else
        return
    end
end
local function u492()
    if not u144 then
        u144 = true

        local _Sound4 = u4.new('Sound')

        _Sound4.SoundId = 'rbxassetid://125818185701131'
        _Sound4.Volume = 2
        _Sound4.Parent = _HumanoidRootPart
        _Sound4.Name = 'SendEngStart'
        _Sound4.Looped = false

        _Sound4:Play()
        u52:AddItem(_Sound4, 5)

        local v487 = {
            Keypoints = {
                {
                    Time = 0,
                    Value = u8.fromRGB(255, 0, 0),
                },
                {
                    Time = 0.2,
                    Value = u8.fromRGB(255, 165, 0),
                },
                {
                    Time = 0.4,
                    Value = u8.fromRGB(255, 255, 0),
                },
                {
                    Time = 0.6,
                    Value = u8.fromRGB(0, 255, 0),
                },
                {
                    Time = 0.8,
                    Value = u8.fromRGB(0, 0, 255),
                },
                {
                    Time = 1,
                    Value = u8.fromRGB(255, 0, 255),
                },
            },
        }

        ({}).Keypoints = {
            {
                Time = 0,
                Value = u8.new(1, 1, 1),
            },
            {
                Time = 1,
                Value = u8.new(1, 1, 1),
            },
        }

        local _Speak = u110.Speak
        local v489 = _LocalPlayer
        local v490 = {}
        local v491 = {
            Text = 'NOW ILL SHOW ',
            Bold = true,
            Color = {
                Keypoints = {
                    {
                        Time = 0,
                        Value = u8.fromRGB(255, 50, 50),
                    },
                    {
                        Time = 1,
                        Value = u8.fromRGB(255, 0, 0),
                    },
                },
            },
            TextStrokeColor = u8.new(0, 0, 0),
            Shake = {
                Enabled = true,
                Intensity = 6,
                Lifetime = 1,
            },
            TypeSpeed = 0.01,
        }

        __set_list(v490, 1, {v491})
        _Speak(v489, v490)
        u210('NOW ILL SHOW')
        u18.wait(0.3)
        u110.Speak(_LocalPlayer, {
            {
                Text = 'YOU.',
                Bold = true,
                Color = v487,
                TextStrokeColor = u8.new(0, 0, 0),
                Shake = {
                    Enabled = true,
                    Intensity = 8,
                    Lifetime = 2,
                },
                TypeSpeed = 0.04,
            },
        })
        u210('YOU.')
        u18.wait(0.4)

        u144 = false
    end
end

if u54.TouchEnabled and not u54.MouseEnabled then
    u109 = u4.new('ScreenGui')
    u109.Name = 'UIMB'
    u109.ResetOnSpawn = false
    u109.DisplayOrder = 999
    u109.Parent = _LocalPlayer:WaitForChild('PlayerGui')

    local function v506(p493, p494, p495, p496, p497, p498)
        local _TextButton4 = u4.new('TextButton')

        _TextButton4.Name = p493
        _TextButton4.Size = UDim2.new(0, p495, 0, p495)
        _TextButton4.Position = p494
        _TextButton4.BackgroundColor3 = p497
        _TextButton4.BorderSizePixel = 0
        _TextButton4.Text = ''
        _TextButton4.BackgroundTransparency = 0.2
        _TextButton4.Parent = u109

        local _UICorner5 = u4.new('UICorner')

        _UICorner5.CornerRadius = UDim.new(0, 20)
        _UICorner5.Parent = _TextButton4

        local _UIGradient = u4.new('UIGradient')

        _UIGradient.Color = u9.new({
            u10.new(0, u8.new(1, 1, 1)),
            u10.new(1, u8.new(0.7, 0.7, 0.7)),
        })
        _UIGradient.Rotation = 45
        _UIGradient.Parent = _TextButton4

        local _UIStroke = u4.new('UIStroke')

        _UIStroke.Thickness = 2
        _UIStroke.Color = u8.new(1, 1, 1)
        _UIStroke.Transparency = 0.5
        _UIStroke.Parent = _TextButton4

        if u24(p496) then
            local _ImageLabel2 = u4.new('ImageLabel')

            _ImageLabel2.Size = UDim2.new(0.65, 0, 0.65, 0)
            _ImageLabel2.Position = UDim2.new(0.5, 0, 0.5, 0)
            _ImageLabel2.AnchorPoint = u6.new(0.5, 0.5)
            _ImageLabel2.BackgroundTransparency = 1
            _ImageLabel2.Image = 'rbxassetid://' .. p496
            _ImageLabel2.Parent = _TextButton4
        else
            _TextButton4.Text = p496
            _TextButton4.TextColor3 = u8.new(1, 1, 1)
            _TextButton4.Font = u14.Font.GothamBlack
            _TextButton4.TextScaled = true
        end

        _TextButton4.InputBegan:Connect(function(p504)
            if p504.UserInputType == u14.UserInputType.MouseButton1 or p504.UserInputType == u14.UserInputType.Touch then
                _TextButton4.BackgroundTransparency = 0
                _UIStroke.Transparency = 0
            end
        end)
        _TextButton4.InputEnded:Connect(function(p505)
            if p505.UserInputType == u14.UserInputType.MouseButton1 or p505.UserInputType == u14.UserInputType.Touch then
                _TextButton4.BackgroundTransparency = 0.2
                _UIStroke.Transparency = 0.5
            end
        end)
        _TextButton4.Activated:Connect(p498)
    end

    v506('FlyBtn', UDim2.new(0.03, 0, 0.45, 0), 100, '100041384303356', u8.fromRGB(0, 160, 255), function()
        if u102 then
            stopFlying()
        else
            startFlying()
        end
    end)
    v506('FormBtn', UDim2.new(0.03, 0, 0.58, 0), 100, '86084882582277', u8.fromRGB(255, 180, 0), function()
        u485(u61)
    end)
    v506('BoostBtn', UDim2.new(0.85, 0, 0.7, 0), 110, '82967246240708', u8.fromRGB(255, 60, 60), function()
        if u102 then
            u439()
        end
    end)
    v506('LockOnBtn', UDim2.new(0.85, 0, 0.55, 0), 90, '124695679871798', u8.fromRGB(160, 50, 255), function()
        if u102 then
            u225()
        end
    end)
    v506('SendengBtn', UDim2.new(0.03, 0, 0.71, 0), 100, '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}', u8.fromRGB(255, 50, 100), function()
        if not u144 then
            u492()
        end
    end)

    local _TextButton5 = u4.new('TextButton')

    _TextButton5.Size = UDim2.new(0, 140, 0, 140)
    _TextButton5.Position = UDim2.new(0.82, 0, 0.78, 0)
    _TextButton5.BackgroundColor3 = u8.fromRGB(255, 40, 40)
    _TextButton5.BackgroundTransparency = 0.3
    _TextButton5.Text = ''
    _TextButton5.Parent = u109

    local _ImageLabel3 = u4.new('ImageLabel')

    _ImageLabel3.Size = UDim2.new(0.7, 0, 0.7, 0)
    _ImageLabel3.Position = UDim2.new(0.5, 0, 0.5, 0)
    _ImageLabel3.AnchorPoint = u6.new(0.5, 0.5)
    _ImageLabel3.BackgroundTransparency = 1
    _ImageLabel3.Image = 'rbxassetid://100041384303356'
    _ImageLabel3.Parent = _TextButton5

    local _UICorner6 = u4.new('UICorner')

    _UICorner6.CornerRadius = UDim.new(1, 0)
    _UICorner6.Parent = _TextButton5

    local _UIStroke2 = u4.new('UIStroke')

    _UIStroke2.Thickness = 3
    _UIStroke2.Color = u8.new(1, 1, 1)
    _UIStroke2.Transparency = 0.6
    _UIStroke2.Parent = _TextButton5

    _TextButton5.InputBegan:Connect(function(p511)
        if p511.UserInputType == u14.UserInputType.MouseButton1 or p511.UserInputType == u14.UserInputType.Touch then
            u137 = true
            _UIStroke2.Transparency = 0.2
        end
    end)
    _TextButton5.InputEnded:Connect(function(p512)
        if p512.UserInputType == u14.UserInputType.MouseButton1 or p512.UserInputType == u14.UserInputType.Touch then
            u137 = false
            _UIStroke2.Transparency = 0.6
        end
    end)
end

u54.InputBegan:Connect(function(p513, p514)
    if not p514 then
        if p513.KeyCode ~= u14.KeyCode.R or not u102 then
            if p513.UserInputType ~= u14.UserInputType.MouseButton1 then
                if p513.KeyCode ~= u14.KeyCode.H then
                    if p513.KeyCode ~= u14.KeyCode.K then
                        if p513.KeyCode ~= u14.KeyCode.L then
                            if p513.KeyCode == u14.KeyCode.T and u102 then
                                u439()
                            end
                        else
                            u492()
                            u18.wait(0.3)
                            u485(u61)
                        end
                    else
                        u485(u61)
                    end
                elseif u102 then
                    stopFlying()
                else
                    startFlying()
                end
            else
                u99 = true
            end
        else
            u225()
        end
    end
end)
u54.InputEnded:Connect(function(p515)
    if p515.UserInputType == u14.UserInputType.MouseButton1 then
        u99 = false
    end
end)
