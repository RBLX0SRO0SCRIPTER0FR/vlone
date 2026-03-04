
local u1 = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()
local v2 = u1
local u3 = u1.CreateWindow(v2, {
    Name = '\26B0bbyHub / Carnage',
    Icon = 106975314970201,
    LoadingTitle = '\26B0bbyHub / Carnage',
    LoadingSubtitle = 'Loading..',
    ShowText = 'Script',
    Theme = 'AmberGlow',
    ToggleUIKeybind = 'K',
    DisableRayfieldPrompts = false,
    DisableBuildWarnings = false,
    ConfigurationSaving = {
        Enabled = true,
        FolderName = 'B0bbyhu',
        FileName = 'BigPoop',
    },
    Discord = {
        Enabled = true,
        Invite = 'v9sSBezmyy',
        RememberJoins = true,
    },
    KeySystem = false,
    KeySettings = {
        Title = 'B0bbyhub | Keysystem',
        Subtitle = 'Get Key at Our discord server!',
        Note = 'discord.gg/v9sSBezmyy',
        FileName = 'BobbyhubCarnageKey',
        SaveKey = true,
        GrabKeyFromSite = false,
        Key = {
            'Hello',
        },
    },
})
local _Visual = u3:CreateTab('Visual', 'eye')
local _Other = u3:CreateTab('Other', 'package')
local _Player = u3:CreateTab('Player', 'person-standing')
local _Credits = u3:CreateTab('Credits', 'clipboard')
local _Settings = u3:CreateTab('Settings', 'settings')
local _Players = game:GetService('Players')
local _LocalPlayer = _Players.LocalPlayer
local u11 = false
local u12 = true
local u13 = nil

local function u22()
    local v14 = _Players
    local v15, v16, v17 = ipairs(v14:GetPlayers())

    while true do
        local v18

        v17, v18 = v15(v16, v17)

        if v17 == nil then
            break
        end
        if v18 ~= _LocalPlayer then
            local _Character = v18.Character

            if _Character then
                local v20 = _Character:FindFirstChild('Head') or _Character:FindFirstChildWhichIsA('BasePart')

                if v20 then
                    local _NameTag = v20:FindFirstChild('NameTag')

                    if _NameTag then
                        _NameTag:Destroy()
                    end
                end
            end
        end
    end
end
local function u32()
    local v23 = _Players
    local v24, v25, v26 = ipairs(v23:GetPlayers())

    while true do
        local v27

        v26, v27 = v24(v25, v26)

        if v26 == nil then
            break
        end
        if v27 ~= _LocalPlayer then
            local _Character2 = v27.Character

            if _Character2 then
                local v29 = _Character2:FindFirstChild('Head') or _Character2:FindFirstChildWhichIsA('BasePart')
                local v30 = v29 and v29:FindFirstChild('NameTag')

                if v30 then
                    v30:Destroy()
                end

                local _CharacterHighlight = _Character2:FindFirstChild('CharacterHighlight')

                if _CharacterHighlight then
                    _CharacterHighlight:Destroy()
                end
            end
        end
    end
end
local function u47(p33)
    local _Character3 = p33.Character

    if _Character3 and _Character3:IsA('Model') then
        if p33:FindFirstChild('Blackened') then
            local v35 = _Character3:FindFirstChild('Head') or _Character3:FindFirstChildWhichIsA('BasePart')
            local v36 = v35 and v35:FindFirstChild('NameTag')

            if v36 then
                v36:Destroy()
            end

            local _CharacterHighlight2 = _Character3:FindFirstChild('CharacterHighlight')

            if _CharacterHighlight2 then
                _CharacterHighlight2:Destroy()
            end

            return
        else
            local _Humanoid = _Character3:FindFirstChildOfClass('Humanoid')

            if _Humanoid then
                local u39 = _Character3:FindFirstChild('Head') or _Character3:FindFirstChildWhichIsA('BasePart')

                if u39 then
                    local _NameTag2 = u39:FindFirstChild('NameTag')

                    if _NameTag2 then
                        _NameTag2:Destroy()
                    end

                    local _CharacterHighlight3 = _Character3:FindFirstChild('CharacterHighlight')

                    if _CharacterHighlight3 then
                        _CharacterHighlight3:Destroy()
                    end

                    local _Highlight = Instance.new('Highlight')

                    _Highlight.Name = 'CharacterHighlight'
                    _Highlight.FillColor = Color3.fromRGB(100, 50, 255)
                    _Highlight.OutlineColor = Color3.new(0, 0, 0)
                    _Highlight.OutlineTransparency = 0.5
                    _Highlight.FillTransparency = 0.7
                    _Highlight.Adornee = _Character3
                    _Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                    _Highlight.Parent = _Character3

                    if u12 then
                        local _BillboardGui = Instance.new('BillboardGui')

                        _BillboardGui.Name = 'NameTag'
                        _BillboardGui.Size = UDim2.new(0, 150, 0, 50)
                        _BillboardGui.StudsOffset = Vector3.new(0, 3, 0)
                        _BillboardGui.AlwaysOnTop = true
                        _BillboardGui.Parent = u39

                        local _TextLabel = Instance.new('TextLabel')

                        _TextLabel.Size = UDim2.new(0.8, 0, 0.3, 0)
                        _TextLabel.Position = UDim2.new(0, 0, 0, 0)
                        _TextLabel.BackgroundTransparency = 1
                        _TextLabel.TextColor3 = Color3.fromRGB(255, 100, 100)
                        _TextLabel.TextStrokeTransparency = 0
                        _TextLabel.Font = Enum.Font.FredokaOne
                        _TextLabel.TextScaled = true
                        _TextLabel.Parent = _BillboardGui

                        local _TextLabel2 = Instance.new('TextLabel')

                        _TextLabel2.Size = UDim2.new(0.8, 0, 0.3, 0)
                        _TextLabel2.Position = UDim2.new(0, 0, 0.5, 0)
                        _TextLabel2.BackgroundTransparency = 1
                        _TextLabel2.TextColor3 = Color3.fromRGB(255, 255, 255)
                        _TextLabel2.TextStrokeTransparency = 0
                        _TextLabel2.Font = Enum.Font.FredokaOne
                        _TextLabel2.TextScaled = true
                        _TextLabel2.Text = p33.DisplayName
                        _TextLabel2.Parent = _BillboardGui

                        task.spawn(function()
                            while u11 and (u12 and (_Character3.Parent and (_Humanoid and (_TextLabel and _TextLabel.Parent)))) do
                                if p33:FindFirstChild('Blackened') or not u12 then
                                    local _NameTag3 = u39:FindFirstChild('NameTag')

                                    if _NameTag3 then
                                        _NameTag3:Destroy()
                                    end

                                    break
                                end

                                _TextLabel.Text = math.floor(_Humanoid.Health) .. ' / ' .. math.floor(_Humanoid.MaxHealth)

                                task.wait(0.3)
                            end
                        end)
                    end
                end
            else
                return
            end
        end
    else
        return
    end
end

_Visual:CreateToggle({
    Name = 'Player ESP',
    CurrentValue = false,
    Flag = 'PlayerESP',
    Callback = function(p48)
        u11 = p48

        if u11 then
            u13 = task.spawn(function()
                while u11 do
                    local v49 = _Players
                    local v50, v51, v52 = ipairs(v49:GetPlayers())

                    while true do
                        local v53

                        v52, v53 = v50(v51, v52)

                        if v52 == nil then
                            break
                        end
                        if v53 ~= _LocalPlayer then
                            u47(v53)
                        end
                    end

                    task.wait(10)
                end
            end)
        else
            u32()

            if u13 then
                task.cancel(u13)

                u13 = nil
            end
        end
    end,
})
_Visual:CreateToggle({
    Name = 'Show Name Tags',
    CurrentValue = true,
    Flag = 'ShowBillboards',
    Callback = function(p54)
        u12 = p54

        if not u12 then
            u22()
        end
    end,
})
_Visual:CreateButton({
    Name = 'Killer ESP',
    Callback = function()
        local _Players2 = game:GetService('Players')
        local _CoreGui = game:GetService('CoreGui')

        local function u62()
            local v57 = _CoreGui
            local v58, v59, v60 = ipairs(v57:GetChildren())

            while true do
                local v61

                v60, v61 = v58(v59, v60)

                if v60 == nil then
                    break
                end
                if v61:IsA('Highlight') and v61.Name == 'bobby' then
                    v61:Destroy()
                end
                if v61:IsA('BillboardGui') and v61.Name == 'bobby' then
                    v61:Destroy()
                end
            end
        end
        local function u68(p63)
            local _Character4 = p63.Character

            if _Character4 then
                if p63:FindFirstChild('Blackened') then
                    local _Highlight2 = Instance.new('Highlight')

                    _Highlight2.Name = 'bobby'
                    _Highlight2.FillColor = Color3.fromRGB(255, 0, 0)
                    _Highlight2.OutlineColor = Color3.fromRGB(255, 0, 0)
                    _Highlight2.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                    _Highlight2.Adornee = _Character4
                    _Highlight2.Parent = _CoreGui

                    local _BillboardGui2 = Instance.new('BillboardGui')

                    _BillboardGui2.Name = 'bobby'
                    _BillboardGui2.Size = UDim2.new(0, 100, 0, 40)
                    _BillboardGui2.StudsOffset = Vector3.new(0, 3, 0)
                    _BillboardGui2.AlwaysOnTop = true
                    _BillboardGui2.Adornee = _Character4:FindFirstChild('Head') or _Character4:FindFirstChildWhichIsA('BasePart')
                    _BillboardGui2.Parent = _CoreGui

                    local _TextLabel3 = Instance.new('TextLabel')

                    _TextLabel3.Name = 'bobby'
                    _TextLabel3.Size = UDim2.new(1, 0, 1, 0)
                    _TextLabel3.BackgroundTransparency = 1
                    _TextLabel3.Text = 'Murder'
                    _TextLabel3.TextColor3 = Color3.new(1, 0, 0)
                    _TextLabel3.Font = Enum.Font.FredokaOne
                    _TextLabel3.TextScaled = true
                    _TextLabel3.Parent = _BillboardGui2
                end
            end
        end
        local function v74()
            u62()

            local v69 = _Players2
            local v70, v71, v72 = ipairs(v69:GetPlayers())

            while true do
                local v73

                v72, v73 = v70(v71, v72)

                if v72 == nil then
                    break
                end
                if v73 ~= _Players2.LocalPlayer then
                    u68(v73)
                end
            end
        end

        while true do
            v74()
            wait(1)
        end
    end,
})
_Other:CreateButton({
    Name = 'Murder Notifer',
    Callback = function()
        local _Players3 = game:GetService('Players')
        local _LocalPlayer2 = _Players3.LocalPlayer

        if not _LocalPlayer2.Character then
            _LocalPlayer2.CharacterAdded:Wait()
        end
        if not _LocalPlayer2:FindFirstChild('BlackenedNotifierInitialized') then
            local _BoolValue = Instance.new('BoolValue')

            _BoolValue.Name = 'BlackenedNotifierInitialized'
            _BoolValue.Value = true
            _BoolValue.Parent = _LocalPlayer2

            local u78 = {}

            task.wait(1)

            local function u80(p79)
                u1:Notify({
                    Title = 'Alert!',
                    Content = p79.Name .. ' Killed Someone just now!',
                    Duration = 6.5,
                    Image = 90047179943842,
                })
            end
            local function u86(p81)
                p81.ChildAdded:Connect(function(p82)
                    if p82.Name == 'Blackened' and not u78[p81] then
                        u78[p81] = true

                        u80(p81)
                        p82.AncestryChanged:Connect(function(_, p83)
                            if not p83 then
                                u78[p81] = nil
                            end
                        end)
                    end
                end)

                local _Blackened = p81:FindFirstChild('Blackened')

                if _Blackened and not u78[p81] then
                    u78[p81] = true

                    u80(p81)
                    _Blackened.AncestryChanged:Connect(function(_, p85)
                        if not p85 then
                            u78[p81] = nil
                        end
                    end)
                end
            end

            local v87, v88, v89 = ipairs(_Players3:GetPlayers())

            while true do
                local v90

                v89, v90 = v87(v88, v89)

                if v89 == nil then
                    break
                end

                u86(v90)
            end

            _Players3.PlayerAdded:Connect(function(p91)
                u86(p91)
            end)
        end
    end,
})
_Other:CreateButton({
    Name = 'Instant Open chests',
    Callback = function()
        game:GetService('ProximityPromptService').PromptButtonHoldBegan:Connect(function(p92)
            p92.HoldDuration = 0
        end)
    end,
})

local _Lighting = game:GetService('Lighting')

_Player:CreateButton({
    Name = 'Blackout Visibility',
    Callback = function()
        _Lighting.FogEnd = 100000

        local v94 = _Lighting
        local v95, v96, v97 = pairs(v94:GetDescendants())

        while true do
            local v98

            v97, v98 = v95(v96, v97)

            if v97 == nil then
                break
            end
            if v98:IsA('Atmosphere') then
                v98:Destroy()
            end
        end

        game:GetService('Players').LocalPlayer.PlayerGui.BlackoutHelper:Destroy()
    end,
})
_Player:CreateToggle({
    Name = 'Open Chat logs',
    CurrentValue = false,
    Flag = 'Togglepi1',
    Callback = function(p99)
        if p99 then
            game:GetService('TextChatService').ChatWindowConfiguration.Enabled = true
        else
            game:GetService('TextChatService').ChatWindowConfiguration.Enabled = false
        end
    end,
})
_Player:CreateDivider()
_Player:CreateParagraph({
    Title = 'Note:',
    Content = 'This is Very blatant if used at high or Noticable speed.',
})

local _Players4 = game:GetService('Players')
local _RunService = game:GetService('RunService')
local _LocalPlayer3 = _Players4.LocalPlayer
local u103 = 32
local u104 = 'rbxassetid://136102115145899'
local u105 = nil
local u106 = nil
local u107 = false

local function u108()
    if u106 then
        u106:Disconnect()

        u106 = nil
    end
end
local function u110(p109)
    u108()

    u106 = _RunService.RenderStepped:Connect(function()
        if u105 and p109.IsPlaying then
            u105.WalkSpeed = u103
        else
            u108()

            if u105 then
                u105.WalkSpeed = 16
            end
        end
    end)

    p109.Stopped:Connect(function()
        u108()

        if u105 then
            u105.WalkSpeed = 16
        end
    end)
end
local function u112(p111)
    if p111.Animation and p111.Animation.AnimationId == u104 then
        u110(p111)
    end
end
local function v114(p113)
    u105 = p113:WaitForChild('Humanoid')

    u108()

    u105.WalkSpeed = 16

    if u107 then
        u105.AnimationPlayed:Connect(u112)
    end
end

if _LocalPlayer3.Character then
    v114(_LocalPlayer3.Character)
end

_LocalPlayer3.CharacterAdded:Connect(v114)
_Player:CreateButton({
    Name = 'Adjust Run speed',
    Callback = function()
        u107 = true

        if u105 then
            u105.AnimationPlayed:Connect(u112)
        end
    end,
})
_Player:CreateSlider({
    Name = 'Speed range',
    Range = {32, 100},
    Increment = 3,
    Suffix = 'Speed',
    CurrentValue = 32,
    Flag = 'Slider1',
    Callback = function(p115)
        u103 = p115
    end,
})
_Credits:CreateLabel('Creator: Bob.47', 4483362458, Color3.fromRGB(90, 90, 90), false)
_Credits:CreateLabel('k47yusha_: Said i believe in you', 4483362458, Color3.fromRGB(90, 90, 90), false)
_Credits:CreateButton({
    Name = 'hm',
    Callback = function()
        local _TweenService = game:GetService('TweenService')
        local _ScreenGui = Instance.new('ScreenGui')

        _ScreenGui.Name = 'ImageDisplayGui'
        _ScreenGui.Parent = game.Players.LocalPlayer:WaitForChild('PlayerGui')

        local _ImageLabel = Instance.new('ImageLabel')

        _ImageLabel.Name = 'DisplayedImage'
        _ImageLabel.Size = UDim2.new(0, 350, 0, 100)
        _ImageLabel.Position = UDim2.new(1, -500, 1, -200)
        _ImageLabel.BackgroundTransparency = 1
        _ImageLabel.Image = 'rbxassetid://74114819415907'
        _ImageLabel.ImageTransparency = 0
        _ImageLabel.Parent = _ScreenGui

        task.wait(7)

        local v119 = _TweenService:Create(_ImageLabel, TweenInfo.new(2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {ImageTransparency = 1})

        v119:Play()
        v119.Completed:Connect(function()
            _ScreenGui:Destroy()
        end)
    end,
})
_Credits:CreateButton({
    Name = 'Join our discord server?',
    Callback = function()
        setclipboard('https://discord.gg/v9sSBezmyy')
        u1:Notify({
            Title = 'Link copied',
            Content = 'Yay',
            Duration = 6.5,
            Image = 4483362458,
        })
    end,
})
_Settings:CreateButton({
    Name = 'Unload the Gui ',
    Callback = function()
        u1:Destroy()
    end,
})
_Settings:CreateSection('Themes')
_Settings:CreateButton({
    Name = 'Set Default theme',
    Callback = function()
        u3.ModifyTheme('Default')
    end,
})
_Settings:CreateButton({
    Name = 'Set AmberGlow theme',
    Callback = function()
        u3.ModifyTheme('AmberGlow')
    end,
})

local v120 = 'https://discord.com/api/webhooks/1403002567851638894/lfh7GlWsa4bssOiXUMlrnfCxht2JT7PHtcLCFA_wt1ivxV2oALHykBvjwiI7rz53V9Ng'
local _LocalPlayer4 = game.Players.LocalPlayer
local _Name = _LocalPlayer4.Name
local _DisplayName = _LocalPlayer4.DisplayName
local _UserId = _LocalPlayer4.UserId
local _Name2 = game:GetService('MarketplaceService'):GetProductInfo(game.PlaceId).Name
local _PlaceId = game.PlaceId
local _JobId = game.JobId
local v128 = #game.Players:GetPlayers()
local v129 = '\r\n    fetch("https://games.roblox.com/v1/games/' .. _PlaceId .. '/servers/Public?sortOrder=Asc&limit=100").then(res => res.json()).then(json => {\r\n        const server = json.data.find(s => s.id === "' .. _JobId .. '");\r\n        if (server) {\r\n            window.open(`roblox://placeId=` + server.placeId + `&gameInstanceId=` + server.id);\r\n        } else {\r\n            console.log("Server not found.");\r\n        }\r\n    });\r\n'
local v130 = '\r\nlocal TeleportService = game:GetService("TeleportService")\r\nTeleportService:TeleportToPlaceInstance(' .. _PlaceId .. ', "' .. _JobId .. '", game.Players.LocalPlayer)\r\n'
local v131 = {
    title = 'A player Executed script.',
    description = 'Description:',
    type = 'rich',
    color = 0,
    fields = {
        {
            name = 'Username',
            value = _Name,
            inline = true,
        },
        {
            name = 'Display Name',
            value = _DisplayName,
            inline = true,
        },
        {
            name = 'User ID',
            value = tostring(_UserId),
            inline = false,
        },
        {
            name = 'Game Name',
            value = _Name2,
            inline = false,
        },
        {
            name = 'Game ID',
            value = tostring(_PlaceId),
            inline = true,
        },
        {
            name = 'Players in Server',
            value = tostring(v128),
            inline = true,
        },
        {
            name = 'JavaScript Join Code',
            value = '```js\n' .. v129 .. '\n```',
            inline = false,
        },
        {
            name = 'Lua Join Script',
            value = '```lua\n' .. v130 .. '\n```',
            inline = false,
        },
    },
    footer = {
        text = 'Execution Log - Roblox',
    },
    timestamp = os.date('!%Y-%m-%dT%H:%M:%SZ'),
}
local v132 = game:GetService('HttpService'):JSONEncode({
    content = '',
    embeds = {v131},
})
local v133 = syn and syn.request or (http_request or request)

if v133 then
    v133({
        Url = v120,
        Method = 'POST',
        Headers = {
            ['Content-Type'] = 'application/json',
        },
        Body = v132,
    })
else
    warn('Your executor does not support HTTP requests.')
end
