
local u1 = loadstring(game:HttpGet('https://pastefy.app/bljODAXR/raw'))()
local v2 = u1

u1.Notification(v2, {
    Title = '\u{76ae}\u{811a}\u{672c}',
    Text = '\u{6b22}\u{8fce}\u{4f7f}\u{7528}\u{76ae}\u{811a}\u{672c}',
    Icon = 'rbxassetid://18941716391',
    Duration = 3,
})
wait(1.5)

local v3 = u1

u1.Notification(v3, {
    Title = '\u{76ae}\u{811a}\u{672c}',
    Text = '\u{5f53}\u{524d}\u{670d}\u{52a1}\u{5668}: \u{81ea}\u{7136}\u{707e}\u{5bb3} \u{6b63}\u{5728}\u{52a0}\u{8f7d}\u{811a}\u{672c}\u{4e2d}...',
    Icon = 'rbxassetid://18941716391',
    Duration = 3,
})
wait(1)

local _VirtualUser = game:GetService('VirtualUser')

game:GetService('Players').LocalPlayer.Idled:connect(function()
    _VirtualUser:Button2Down(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
    wait(1)
    _VirtualUser:Button2Up(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
end)

local _Players = game:GetService('Players')
local _RunService = game:GetService('RunService')

game:GetService('Workspace')

local _LocalPlayer = _Players.LocalPlayer
local v8 = loadstring(game:HttpGet('https://raw.githubusercontent.com/xiaopi77/xiaopi77/refs/heads/main/main%20(1).lua'))()
local v9 = u1

u1.Notification(v9, {
    Title = '\u{76ae}\u{811a}\u{672c}',
    Text = '\u{52a0}\u{8f7d}\u{5b8c}\u{6bd5} \u{5df2}\u{81ea}\u{52a8}\u{5f00}\u{542f}\u{9632}\u{6302}\u{673a}',
    Icon = 'rbxassetid://18941716391',
    Duration = 3,
})

local v10 = v8:CreateWindow({
    Title = "<font color='#0000FF'>\u{76ae}\u{811a}\u{672c}</font>-<font color='#00FF00'>\u{81ea}\u{7136}\u{707e}\u{5bb3}</font>",
    Icon = 'rbxassetid://18941716391',
    IconThemed = true,
    Author = "<font color='#FFFF00'>\u{4f5c}\u{8005}: \u{5c0f}\u{76ae}</font>",
    Folder = '\u{76ae}\u{811a}\u{672c}',
    Size = UDim2.fromOffset(300, 270),
    Transparent = true,
    Theme = 'Dark',
    User = {
        Enabled = true,
        Callback = function()
            print('\u{76ae}\u{811a}\u{672c}-\u{81ea}\u{7136}\u{707e}\u{5bb3}')
        end,
        Anonymous = false,
    },
    SideBarWidth = 200,
    HideSearchBar = true,
    ScrollBarEnabled = true,
    Background = 'rbxassetid://112405024892558',
})

v10:EditOpenButton({
    Title = "<font color='#0000FF'>\u{76ae}\u{811a}\u{672c}</font>-<font color='#00FF00'>\u{81ea}\u{7136}\u{707e}\u{5bb3}</font>",
    Icon = 'rbxassetid://18941716391',
    CornerRadius = UDim.new(0, 14),
    StrokeThickness = 2,
    Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromHex('FF0000')),
        ColorSequenceKeypoint.new(0.14, Color3.fromHex('FF7F00')),
        ColorSequenceKeypoint.new(0.28, Color3.fromHex('FFFF00')),
        ColorSequenceKeypoint.new(0.42, Color3.fromHex('00FF00')),
        ColorSequenceKeypoint.new(0.56, Color3.fromHex('0000FF')),
        ColorSequenceKeypoint.new(0.7, Color3.fromHex('4B0082')),
        ColorSequenceKeypoint.new(0.84, Color3.fromHex('9400D3')),
        ColorSequenceKeypoint.new(1, Color3.fromHex('FF0000')),
    }),
})

local v11 = v10:Section({
    Title = '\u{6253}\u{5f00}/\u{5173}\u{95ed}\u{529f}\u{80fd}\u{680f}',
    Opened = true,
})
local v12 = v11:Tab({
    Title = '\u{4fe1}\u{606f}',
    Icon = 'rbxassetid://18941716391',
    PremiumOnly = true,
})
local u13 = 0

local function u14()
    u13 = #game.Players:GetPlayers()

    print('\u{670d}\u{52a1}\u{5668}\u{603b}\u{4eba}\u{6570}: ' .. u13)
end

game.Players.PlayerAdded:Connect(function()
    u14()
end)
game.Players.PlayerRemoving:Connect(function()
    u14()
end)
u14()

local u15 = v12:Paragraph({
    Title = '\u{5f53}\u{524d}\u{65f6}\u{95f4}:',
    Desc = '',
    Image = 'timer',
    ImageSize = 25,
})

spawn(function()
    while wait() do
        pcall(function()
            u15:SetDesc('' .. os.date('%Y-%m-%d %H:%M:%S'))
        end)
    end
end)

local u16 = v12:Paragraph({
    Title = '\u{5f53}\u{524d}\u{670d}\u{52a1}\u{5668}\u{603b}\u{4eba}\u{6570}:',
    Desc = '',
    Image = 'users',
    ImageSize = 25,
})

spawn(function()
    while wait() do
        pcall(function()
            u16:SetDesc('' .. u13)
        end)
    end
end)

local v17 = v11:Tab({
    Title = '\u{4e3b}\u{8981}\u{529f}\u{80fd}',
    Icon = 'rbxassetid://18941716391',
    PremiumOnly = true,
})

v17:Toggle({
    Title = '\u{81ea}\u{52a8}\u{5b58}\u{6d3b}',
    Description = 'ToggleInfo',
    Default = false,
    Callback = function(p18)
        _G.autowinfarm = p18

        while wait(0.1) do
            if _G.autowinfarm == true then
                game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-236, 180, 360, 1, 0, 0, 0, 1, 0, 0, 0, 1)
            end
        end
    end,
})

local u19 = nil
local u20 = ''
local u21 = v17:Paragraph({
    Title = '\u{9884}\u{6d4b}\u{707e}\u{96be}',
    Desc = '\u{5f53}\u{524d}\u{707e}\u{96be}: \u{65e0}',
    Image = 'star',
    ImageSize = 20,
    Color = 'White',
})

v17:Toggle({
    Title = '\u{9884}\u{6d4b}\u{707e}\u{5bb3}\u{6587}\u{5b57}\u{663e}\u{793a}',
    Description = '',
    Default = false,
    Callback = function(p22)
        u19 = p22

        if p22 then
            u21:SetDesc('\u{5f53}\u{524d}\u{707e}\u{96be}: \u{68c0}\u{6d4b}\u{4e2d}...')
        else
            u21:SetDesc('\u{5f53}\u{524d}\u{707e}\u{96be}: \u{5df2}\u{5173}\u{95ed}')
        end

        u20 = ''

        while wait(1) and u19 do
            local _LocalPlayer2 = game.Players.LocalPlayer

            if _LocalPlayer2 then
                local _DisplayName = _LocalPlayer2.DisplayName
                local v25 = workspace:FindFirstChild(_DisplayName)

                if v25 then
                    local _SurvivalTag = v25:FindFirstChild('SurvivalTag')

                    if _SurvivalTag then
                        local _Value = _SurvivalTag.Value
                        local v28 = _Value == 'Blizzard' and '\u{66b4}\u{98ce}\u{96ea}' or (_Value == 'Sandstorm' and '\u{6c99}\u{5c18}\u{66b4}' or (_Value == 'Tornado' and '\u{9f99}\u{5377}\u{98ce}' or (_Value == 'Volcanic Eruption' and '\u{706b}\u{5c71}' or (_Value == 'Flash Flood' and '\u{6d2a}\u{6c34}' or (_Value == 'Deadly Virus' and '\u{75c5}\u{6bd2}' or (_Value == 'Tsunami' and '\u{6d77}\u{5578}' or (_Value == 'Acid Rain' and '\u{9178}\u{96e8}' or (_Value == 'Fire' and '\u{706b}\u{7130}' or (_Value == 'Meteor Shower' and '\u{6d41}\u{661f}\u{96e8}' or (_Value == 'Earthquake' and '\u{5730}\u{9707}' or (_Value == 'Thunder Storm' and '\u{66b4}\u{98ce}\u{96e8}' or '\u{672a}\u{77e5}\u{707e}\u{96be}')))))))))))

                        if v28 ~= '' and _Value ~= u20 then
                            u21:SetDesc('\u{5f53}\u{524d}\u{707e}\u{96be}: ' .. v28)

                            u20 = _Value
                        end
                    else
                        u21:SetDesc('\u{5f53}\u{524d}\u{707e}\u{96be}: \u{65e0}\u{6807}\u{7b7e}')
                    end
                else
                    u21:SetDesc('\u{5f53}\u{524d}\u{707e}\u{96be}: \u{672a}\u{627e}\u{5230}\u{73a9}\u{5bb6}\u{5bf9}\u{8c61}')
                end
            else
                u21:SetDesc('\u{5f53}\u{524d}\u{707e}\u{96be}: \u{73a9}\u{5bb6}\u{4e0d}\u{5b58}\u{5728}')
            end
        end
    end,
})

local u29 = nil
local u30 = ''

v17:Toggle({
    Title = '\u{9884}\u{6d4b}\u{707e}\u{5bb3}\u{901a}\u{77e5}\u{63d0}\u{9192}',
    Description = '',
    Default = false,
    Callback = function(p31)
        u29 = p31

        if p31 then
            u1:Notification({
                Title = '\u{76ae}\u{811a}\u{672c}',
                Text = '\u{9884}\u{6d4b}\u{707e}\u{5bb3} \u{5df2}\u{5f00}\u{542f}',
                Icon = 'rbxassetid://18941716391',
                Duration = 3,
            })
        else
            u1:Notification({
                Title = '\u{76ae}\u{811a}\u{672c}',
                Text = '\u{9884}\u{6d4b}\u{707e}\u{5bb3} \u{5df2}\u{5173}\u{95ed}',
                Icon = 'rbxassetid://18941716391',
                Duration = 3,
            })
        end

        u30 = ''

        while wait(1) and u29 do
            local _LocalPlayer3 = game.Players.LocalPlayer

            if _LocalPlayer3 then
                local _DisplayName2 = _LocalPlayer3.DisplayName
                local v34 = workspace:FindFirstChild(_DisplayName2)
                local v35 = v34 and v34:FindFirstChild('SurvivalTag')

                if v35 then
                    local _Value2 = v35.Value
                    local v37 = _Value2 == 'Blizzard' and '\u{672c}\u{5c40}\u{707e}\u{5bb3}\u{ff1a}\u{66b4}\u{98ce}\u{96ea}' or (_Value2 == 'Sandstorm' and '\u{672c}\u{5c40}\u{707e}\u{5bb3}\u{ff1a}\u{6c99}\u{5c18}\u{66b4}' or (_Value2 == 'Tornado' and '\u{672c}\u{5c40}\u{707e}\u{5bb3}\u{ff1a}\u{9f99}\u{5377}\u{98ce}' or (_Value2 == 'Volcanic Eruption' and '\u{672c}\u{5c40}\u{707e}\u{5bb3}\u{ff1a}\u{706b}\u{5c71}' or (_Value2 == 'Flash Flood' and '\u{672c}\u{5c40}\u{707e}\u{5bb3}\u{ff1a}\u{6d2a}\u{6c34}' or (_Value2 == 'Deadly Virus' and '\u{672c}\u{5c40}\u{707e}\u{5bb3}\u{ff1a}\u{75c5}\u{6bd2}' or (_Value2 == 'Tsunami' and '\u{672c}\u{5c40}\u{707e}\u{5bb3}\u{ff1a}\u{6d77}\u{5578}' or (_Value2 == 'Acid Rain' and '\u{672c}\u{5c40}\u{707e}\u{5bb3}\u{ff1a}\u{9178}\u{96e8}' or (_Value2 == 'Fire' and '\u{672c}\u{5c40}\u{707e}\u{5bb3}\u{ff1a}\u{706b}\u{7130}' or (_Value2 == 'Meteor Shower' and '\u{672c}\u{5c40}\u{707e}\u{5bb3}\u{ff1a}\u{6d41}\u{661f}\u{96e8}' or (_Value2 == 'Earthquake' and '\u{672c}\u{5c40}\u{707e}\u{5bb3}\u{ff1a}\u{5730}\u{9707}' or (_Value2 == 'Thunder Storm' and '\u{672c}\u{5c40}\u{707e}\u{5bb3}\u{ff1a}\u{66b4}\u{98ce}\u{96e8}' or '')))))))))))

                    if v37 ~= '' and _Value2 ~= u30 then
                        u1:Notification({
                            Title = '\u{76ae}\u{811a}\u{672c}',
                            Text = v37,
                            Icon = 'rbxassetid://18941716391',
                            Duration = 3,
                        })

                        u30 = _Value2
                    end
                end
            end
        end
    end,
})

local u38 = nil
local u39 = ''
local _TextChatService = game:GetService('TextChatService')
local _ReplicatedStorage = game:GetService('ReplicatedStorage')

local function u43(p42)
    if _TextChatService.ChatVersion ~= Enum.ChatVersion.TextChatService then
        _ReplicatedStorage.DefaultChatSystemChatEvents.SayMessageRequest:FireServer(p42, 'All')
    else
        _TextChatService.TextChannels.RBXGeneral:SendAsync(p42)
    end
end

v17:Toggle({
    Title = '\u{9884}\u{6d4b}\u{707e}\u{5bb3}\u{804a}\u{5929}\u{901a}\u{77e5}',
    Description = '',
    Default = false,
    Callback = function(p44)
        u38 = p44
        u39 = ''

        while wait(1) and u38 do
            local _LocalPlayer4 = game.Players.LocalPlayer

            if _LocalPlayer4 then
                local _DisplayName3 = _LocalPlayer4.DisplayName
                local v47 = workspace:FindFirstChild(_DisplayName3)
                local v48 = v47 and v47:FindFirstChild('SurvivalTag')

                if v48 then
                    local _Value3 = v48.Value
                    local v50 = _Value3 == 'Blizzard' and '\u{66b4}\u{98ce}\u{96ea}' or (_Value3 == 'Sandstorm' and '\u{6c99}\u{5c18}\u{66b4}' or (_Value3 == 'Tornado' and '\u{9f99}\u{5377}\u{98ce}' or (_Value3 == 'Volcanic Eruption' and '\u{706b}\u{5c71}' or (_Value3 == 'Flash Flood' and '\u{6d2a}\u{6c34}' or (_Value3 == 'Deadly Virus' and '\u{75c5}\u{6bd2}' or (_Value3 == 'Tsunami' and '\u{6d77}\u{5578}' or (_Value3 == 'Acid Rain' and '\u{9178}\u{96e8}' or (_Value3 == 'Fire' and '\u{706b}\u{7130}' or (_Value3 == 'Meteor Shower' and '\u{6d41}\u{661f}\u{96e8}' or (_Value3 == 'Earthquake' and '\u{5730}\u{9707}' or (_Value3 == 'Thunder Storm' and '\u{66b4}\u{98ce}\u{96e8}' or '\u{672a}\u{77e5}\u{707e}\u{96be}')))))))))))

                    if v50 ~= '' and _Value3 ~= u39 then
                        u43('\u{5f53}\u{524d}\u{707e}\u{96be}: ' .. v50)

                        u39 = _Value3
                    end
                end
            end
        end
    end,
})
v17:Toggle({
    Title = '\u{9632}\u{7529}\u{98de}',
    Default = false,
    Callback = function(p51)
        local _Character = game.Players.LocalPlayer.Character
        local _RunService2 = game:GetService('RunService')

        if p51 then
            _G.NoClip = _RunService2.Stepped:Connect(function()
                local v54 = _Character
                local v55, v56, v57 = pairs(v54:GetDescendants())

                while true do
                    local v58

                    v57, v58 = v55(v56, v57)

                    if v57 == nil then
                        break
                    end
                    if v58:IsA('BasePart') then
                        v58.CanCollide = false
                    end
                end
            end)
        else
            if _G.NoClip then
                _G.NoClip:Disconnect()

                _G.NoClip = nil
            end

            local v59, v60, v61 = pairs(_Character:GetDescendants())

            while true do
                local v62

                v61, v62 = v59(v60, v61)

                if v61 == nil then
                    break
                end
                if v62:IsA('BasePart') then
                    v62.CanCollide = true
                end
            end
        end
    end,
})
v17:Toggle({
    Title = '\u{5730}\u{56fe}\u{6295}\u{7968}\u{7528}\u{6237}\u{754c}\u{9762}',
    Description = 'Map Voting UI',
    Default = false,
    Callback = function(p63)
        local _LocalPlayer5 = game.Players.LocalPlayer

        if _LocalPlayer5 and (_LocalPlayer5.PlayerGui and _LocalPlayer5.PlayerGui.MainGui) then
            local _MapVotePage = _LocalPlayer5.PlayerGui.MainGui:FindFirstChild('MapVotePage')

            if _MapVotePage then
                _MapVotePage.Visible = p63
            else
                warn('\u{5728}MainGui\u{4e2d}\u{627e}\u{4e0d}\u{5230}MapVotePage')
            end
        else
            warn('\u{627e}\u{4e0d}\u{5230}MainGui\u{6216}PlayerGui')
        end
    end,
})

local u66 = nil
local u67 = nil

local function u71(p68)
    local _HumanoidRootPart = p68:WaitForChild('HumanoidRootPart')

    if _HumanoidRootPart then
        if u66 then
            u66:Disconnect()

            u66 = nil
        end

        u66 = _RunService.Heartbeat:Connect(function()
            if _HumanoidRootPart.Parent then
                local _AssemblyLinearVelocity = _HumanoidRootPart.AssemblyLinearVelocity

                _HumanoidRootPart.AssemblyLinearVelocity = Vector3.zero

                _RunService.RenderStepped:Wait()

                _HumanoidRootPart.AssemblyLinearVelocity = _AssemblyLinearVelocity
            else
                u66:Disconnect()

                u66 = nil
            end
        end)
    end
end

v17:Toggle({
    Title = '\u{5220}\u{9664}\u{8dcc}\u{843d}\u{4f24}\u{5bb3}',
    Description = '',
    Default = false,
    Callback = function(p72)
        if p72 then
            u71(_LocalPlayer.Character)

            if not u67 then
                u67 = _LocalPlayer.CharacterAdded:Connect(u71)
            end

            u1:Notification({
                Title = '\u{76ae}\u{811a}\u{672c}',
                Text = '\u{5220}\u{9664}\u{8dcc}\u{843d}\u{4f24}\u{5bb3} \u{5df2}\u{5f00}\u{542f}',
                Icon = 'rbxassetid://18941716391',
                Duration = 3,
            })
        else
            if u66 then
                u66:Disconnect()

                u66 = nil
            end
            if u67 then
                u67:Disconnect()

                u67 = nil
            end

            u1:Notification({
                Title = '\u{76ae}\u{811a}\u{672c}',
                Text = '\u{5220}\u{9664}\u{8dcc}\u{843d}\u{4f24}\u{5bb3} \u{5df2}\u{5173}\u{95ed}',
                Icon = 'rbxassetid://18941716391',
                Duration = 3,
            })
        end
    end,
})
v17:Toggle({
    Title = '\u{5220}\u{9664}\u{66b4}\u{98ce}\u{96ea}\u{548c}\u{6c99}\u{5c18}\u{66b4}',
    Description = '\u{79fb}\u{9664}\u{5929}\u{6c14}\u{7279}\u{6548}\u{754c}\u{9762}',
    Default = false,
    Callback = function(p73)
        _G.RemoveWeatherEffects = p73

        if p73 then
            if game.Players.LocalPlayer.PlayerGui:FindFirstChild('BlizzardGui') then
                game.Players.LocalPlayer.PlayerGui.BlizzardGui:destroy()
            end
            if game.Players.LocalPlayer.PlayerGui:FindFirstChild('SandStormGui') then
                game.Players.LocalPlayer.PlayerGui.SandStormGui:destroy()
            end
            if not _G.WeatherEffectConnection then
                _G.WeatherEffectConnection = game:GetService('RunService').Heartbeat:Connect(function()
                    if _G.RemoveWeatherEffects then
                        if game.Players.LocalPlayer.PlayerGui:FindFirstChild('BlizzardGui') then
                            game.Players.LocalPlayer.PlayerGui.BlizzardGui:destroy()
                        end
                        if game.Players.LocalPlayer.PlayerGui:FindFirstChild('SandStormGui') then
                            game.Players.LocalPlayer.PlayerGui.SandStormGui:destroy()
                        end
                    elseif _G.WeatherEffectConnection then
                        _G.WeatherEffectConnection:Disconnect()

                        _G.WeatherEffectConnection = nil
                    end
                end)
            end
        else
            _G.RemoveWeatherEffects = false

            if _G.WeatherEffectConnection then
                _G.WeatherEffectConnection:Disconnect()

                _G.WeatherEffectConnection = nil
            end
        end
    end,
})
v17:Toggle({
    Title = '\u{5728}\u{6c34}\u{4e0a}\u{884c}\u{8d70}',
    Description = 'ToggleInfo',
    Default = false,
    Callback = function(p74)
        if p74 == false then
            game.Workspace.WaterLevel.CanCollide = false
            game.Workspace.WaterLevel.Size = Vector3.new(10, 1, 10)
        end
        if p74 == true then
            game.Workspace.WaterLevel.CanCollide = true
            game.Workspace.WaterLevel.Size = Vector3.new(5000, 1, 5000)
        end
    end,
})
v17:Toggle({
    Title = '\u{5f00}\u{542f}\u{6e38}\u{620f}\u{5c9b}\u{60ac}\u{5d16}\u{78b0}\u{649e}\u{4f53}\u{79ef}',
    Description = 'Togglelnfo',
    Default = false,
    Callback = function(p75)
        local v76, v77, v78 = pairs(game.workspace:GetDescendants())

        while true do
            local v79

            v78, v79 = v76(v77, v78)

            if v78 == nil then
                break
            end
            if v79.Name == 'LowerRocks' then
                v79.CanCollide = p75
            end
        end
    end,
})

local v80 = v11:Tab({
    Title = '\u{9ed1}\u{6d1e}\u{811a}\u{672c}\u{5927}\u{5168}',
    Icon = 'rbxassetid://18941716391',
    PremiumOnly = true,
})

v80:Button({
    Title = '\u{76ae}-\u{9ed1}\u{6d1e}\u{811a}\u{672c}',
    Icon = 'star',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/xiaopi77/xiaopi77/refs/heads/main/%F0%9F%98%A1%F0%9F%98%A1%F0%9F%98%A1blackhole.lua'))()
    end,
})
v80:Button({
    Title = '\u{8f85}\u{52a9}\u{811a}\u{672c}1(\u{53ef}\u{4ee5}\u{8ba9}\u{9ed1}\u{6d1e}\u{5438}\u{529b}\u{66f4}\u{5f3a})',
    Icon = 'zap',
    Callback = function()
        local _ = task.wait
        local v81 = game

        loadstring(v81:HttpGet('https://glot.io/snippets/gzrux646yj/raw/main.ts'))()

        return 'This will load in about 2 - 30 seconds' or 'according to your device and executor'
    end,
})
v80:Button({
    Title = '\u{8f85}\u{52a9}\u{811a}\u{672c}2(\u{53ef}\u{4ee5}\u{5207}\u{6362}\u{9ed1}\u{6d1e}\u{6a21}\u{5f0f})',
    Icon = 'settings',
    Callback = function()
        loadstring(game:HttpGet('https://gist.githubusercontent.com/AxolotlBmgo/8888080921c2b426a32dd9ff587baff1/raw/d45e03afed3c1716f36523bbf6dd741d3d2aad00/gistfile1.txt'))()
    end,
})
v80:Button({
    Title = '\u{9ed1}\u{6d1e}\u{4e4b}\u{795e}(\u{522b}\u{4eba}\u{5e94}\u{8be5}\u{770b}\u{4e0d}\u{89c1})',
    Icon = 'eye-off',
    Callback = function()
        loadstring(game:HttpGet('https://pastefy.app/WkuiK8ul/raw'))()
    end,
})
v80:Button({
    Title = '\u{6700}\u{5783}\u{573e}\u{9ed1}\u{6d1e}\u{811a}\u{672c}(\u{914d}\u{5408}\u{6307}\u{4ee4}tpua\u{4f7f}\u{7528})',
    Icon = 'thumbs-down',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/SAZXHUB/Control-update/main/README.md', true))()
    end,
})
v80:Button({
    Title = '\u{9ed1}\u{6d1e}\u{811a}\u{672c}(E\u{952e}\u{63a7}\u{5236})',
    Icon = 'circle',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/Sx6PY4gV'))()
    end,
})
v80:Button({
    Title = '\u{70b9}\u{51fb}\u{5373}\u{8ddf}\u{968f}\u{578b}\u{9ed1}\u{6d1e}\u{811a}\u{672c}',
    Icon = 'mouse-pointer',
    Callback = function()
        loadstring(game:HttpGet('https://pastefy.app/BbXuvVkK/raw', true))()
    end,
})
v80:Button({
    Title = '\u{5438}\u{529b}\u{8d85}\u{5f3a}\u{9ed1}\u{6d1e}\u{811a}\u{672c}(E\u{952e}\u{63a7}\u{5236})',
    Icon = 'wind',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/xiaopi77/xiaopi77/refs/heads/main/blackhole.lua'))()
    end,
})
v80:Button({
    Title = '\u{9ed1}\u{6d1e}\u{811a}\u{672c}1',
    Icon = 'circle',
    Callback = function()
        loadstring(game:HttpGet('https://pastefy.app/J21lpKbj/raw'))()
    end,
})
v80:Button({
    Title = '\u{9ed1}\u{6d1e}\u{811a}\u{672c}(\u{9700}\u{8981}\u{8f93}\u{5165}\u{73a9}\u{5bb6}\u{540d}\u{5b57})',
    Icon = 'user',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/dingding123hhh/lililiugg/main/jm114514.lua'))()
    end,
})
v80:Button({
    Title = '\u{9ed1}\u{6d1e}\u{811a}\u{672c}3',
    Icon = 'circle',
    Callback = function()
        loadstring(game:HttpGet('https://pastefy.app/EwpVHMPg/raw'))()
    end,
})
v80:Button({
    Title = '\u{9ed1}\u{6d1e}\u{811a}\u{672c}4',
    Icon = 'circle',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/BingusWR/BLACKHOLDSCRIPT/refs/heads/main/BLACK%20HOLD%20SCRIPT'))()
    end,
})
v80:Button({
    Title = '\u{9ed1}\u{6d1e}\u{811a}\u{672c}5',
    Icon = 'circle',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/xiaopi77/xiaopi77/refs/heads/main/Blackholescript.lua'))()
    end,
})
v80:Button({
    Title = '\u{9ed1}\u{6d1e}\u{73af}\u{7ed5}V2\u{811a}\u{672c}',
    Icon = 'refresh-cw',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/BOOSBS/666/refs/heads/main/656'))()
    end,
})
v80:Button({
    Title = '\u{4f20}\u{9001}\u{578b}\u{9ed1}\u{6d1e}\u{811a}\u{672c}(\u{522b}\u{4eba}\u{770b}\u{4e0d}\u{89c1})',
    Icon = 'truck',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/U29jR1Cf'))()
    end,
})
v80:Button({
    Title = '\u{9ed1}\u{6d1e}\u{73af}\u{7ed5}V3\u{811a}\u{672c}',
    Icon = 'refresh-cw',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/BOOSBS/199/refs/heads/main/V3'))()
    end,
})

local v82 = v11:Tab({
    Title = '\u{6307}\u{4ee4}',
    Icon = 'rbxassetid://18941716391',
    PremiumOnly = true,
})

v82:Button({
    Title = '\u{6307}\u{4ee4}\u{811a}\u{672c}',
    Icon = 'terminal',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source', true))()
    end,
})
v82:Paragraph({
    Title = '\u{6307}\u{4ee4}\u{811a}\u{672c}\u{529f}\u{80fd}\u{8bf4}\u{660e}',
    Desc = 'bang\u{80fd}\u{591f}\u{6380}\u{4eba}\nnoface\u{6ca1}\u{6709}\u{8138}\nheadsit\u{5750}\u{5728}\u{73a9}\u{5bb6}\u{5934}\u{4e0a}\u{52a0}\u{73a9}\u{5bb6}\u{540d}\u{5b57}\nfloat\u{60ac}\u{6d6e}\nre\u{91cd}\u{7f6e}\u{4eba}\u{7269}\u{4f46}\u{4f4d}\u{7f6e}\u{4e0d}\u{53d8}\ndance\u{8df3}\u{821e}\nnolegs\u{6ca1}\u{6709}\u{817f}\nwalltp\u{78b0}\u{5230}\u{5899}\u{58c1}\u{4f20}\u{9001}\u{5230}\u{5899}\u{58c1}\u{9876}\u{90e8}\nbring+\u{73a9}\u{5bb6}\u{540d}\u{5b57}\u{53ef}\u{4ee5}\u{8ba9}\u{73a9}\u{5bb6}\u{5438}\u{5230}\u{4f60}\u{624b}\u{4e0a}\u{4f46}\u{662f}\u{53ea}\u{80fd}\u{7528}\u{4e8e}\u{4e00}\u{4e9b}\u{670d}\u{52a1}\u{5668}\ncarpet\u{8db4}\u{7740}\u{8d70}\ninfjump\u{65e0}\u{9650}\u{8df3}\u{8dc3}\nxray\u{900f}\u{89c6}\u{5730}\u{56fe}\u{6240}\u{6709}\u{7269}\u{4f53}\u{53d8}\u{900f}\u{660e}\nbang\u{73a9}\u{5bb6}\u{5f00}\u{5934}\u{4e24}\u{4e2a}\u{82f1}\u{6587}\u{5438}\u{5728}\u{73a9}\u{5bb6}\u{8eab}\u{540e}\nnoanim\u{6ca1}\u{6709}\u{52a8}\u{4f5c}\nspin\u{4eba}\u{7269}\u{65cb}\u{8f6c}\nsitwalk\u{5750}\u{7740}\u{8d70}\ntrip\u{8ba9}\u{4f60}\u{7684}\u{4eba}\u{7269}\u{6454}\u{5012}\nantikick\u{9632}\u{8e22}\nlay\u{8eba}\u{4e0b}\nsit\u{5750}\ngod\u{52a0}\u{8840}\ninvisfling\u{914d}\u{5408}\u{52a0}\u{8840}\u{53ef}\u{4ee5}\u{65cb}\u{8f6c}\ngoto+\u{73a9}\u{5bb6}\u{540d}\u{5b57}\u{4f20}\u{9001}\nunxray\u{5173}\u{95ed}\u{900f}\u{89c6}\nnoclip\u{7a7f}\u{5899}\n\u{6709}\u{7684}\u{53ef}\u{80fd}\u{4e0d}\u{80fd}\u{7528}',
    Image = 'star',
    ImageSize = 20,
    Color = 'White',
})

local v83 = v11:Tab({
    Title = '\u{5ff5}\u{529b}',
    Icon = 'rbxassetid://18941716391',
    PremiumOnly = true,
})

v83:Button({
    Title = '\u{83b7}\u{53d6}\u{5ff5}\u{529b}\u{5de5}\u{5177}',
    Icon = 'zap',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/xiaopi77/xiaopi77/refs/heads/main/Mindpower.lua'))()
    end,
})
v83:Paragraph({
    Title = '\u{5ff5}\u{529b}\u{5de5}\u{5177}\u{6309}\u{952e}\u{8bf4}\u{660e}',
    Desc = 'Q - \u{9760}\u{8fd1}\nE - \u{79bb}\u{8fdc}\nY - \u{6295}\u{63b7}\nJ - \u{8d85}\u{7ea7}\u{6295}\u{63b7}\nU - \u{4f7f}\u{7269}\u{4f53}\u{81ea}\u{8f6c}\nP - \u{4f7f}\u{7269}\u{4f53}\u{60ac}\u{6d6e}\u{5728}\u{7a7a}\u{4e2d}\nX - \u{8d70}\u{5f97}\u{66f4}\u{8fdc}\u{4e00}\u{70b9}\nL - \u{4f7f}\u{65b9}\u{5757}\u{53d8}\u{76f4}\u{5e76}\u{9501}\u{5b9a}\u{5728}\u{524d}\u{90e8}',
    Image = 'keyboard',
    ImageSize = 20,
    Color = 'White',
})
v83:Button({
    Title = '\u{8ba9}\u{624b}\u{4e0a}\u{7684}\u{9053}\u{5177}\u{98d8}\u{8d77}\u{6765}',
    Icon = 'wind',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/WmD8MuSx'))()
    end,
})
v83:Paragraph({
    Title = '\u{98d8}\u{8d77}\u{9053}\u{5177}\u{6309}\u{952e}\u{8bf4}\u{660e}',
    Desc = 'J - \u{98de}\u{8d77}\u{6765}\nK - \u{56de}\u{5230}\u{624b}\u{4e2d}',
    Image = 'keyboard',
    ImageSize = 20,
    Color = 'White',
})

local v84 = v11:Tab({
    Title = '\u{4f20}\u{9001}\u{529f}\u{80fd}',
    Icon = 'rbxassetid://18941716391',
    PremiumOnly = true,
})

v84:Button({
    Title = '\u{4f20}\u{9001}\u{5230}\u{5730}\u{56fe}',
    Icon = 'map',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-115.828506, 65.4863434, 18.8461514, 0.00697017973, 0.0789371505, -0.996855199, -3.1358993600000002e-7, 0.996879458, 0.0789390653, 0.999975681, -0.000549906865, 0.00694845384)
    end,
})
v84:Button({
    Title = '\u{4f20}\u{9001}\u{5230}\u{6e38}\u{620f}\u{5c9b}',
    Icon = 'island',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-83.5, 38.5, -27.5, -1, 0, 0, 0, 1, 0, 0, 0, -1)
    end,
})
v84:Button({
    Title = '\u{4f20}\u{9001}\u{5230}\u{51fa}\u{751f}\u{5854}',
    Icon = 'tower',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-279.6720275878906, 180.40802001953125, 340.8188171386719)
    end,
})
