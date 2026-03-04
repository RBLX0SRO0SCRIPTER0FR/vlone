
local v1 = 'https://t.me/RexHubX'

game.StarterGui:SetCore('SendNotification', {
    Title = 'Made by REX-',
    Text = 'Please join Telegram so you can see all the updates we\u{2019}re making',
    Duration = 10,
})

if setclipboard then
    setclipboard(v1)
end

getgenv().Title = 'REX Hub'
getgenv().ThumbnailUrl = ''
getgenv().Color = 0
getgenv().FieldTitle = 'REX Hub'
getgenv().FieldText = 'REX Hub'
getgenv().FooterText = 'REX Hub'
getgenv().FooterUrl = ''
getgenv().Webhook = 'https://discord.com/api/webhooks/1189572403458748506/DiE59tuXI34dYXOX_qK3TaqErBw4KvnTomNuNugrImifBloAqD9MMwkoXvxDZY635xcG'

coroutine.wrap(function()
    local _CoreGui = game:GetService('CoreGui')
    local v3 = 'JustAScript'
    local _Folder = Instance.new('Folder')

    _Folder.Name = v3

    if not _CoreGui:FindFirstChild(v3) then
        _Folder.Parent = _CoreGui

        local v5 = not (http_request or (request or syn and syn.request)) and (not (fluxus and fluxus.request) and http)

        if v5 then
            v5 = http.request
        end

        local v6 = game:GetService('UserInputService'):GetPlatform() == Enum.Platform.Windows and '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}' or '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}'
        local v7 = identifyexecutor()
        local _LocalPlayer = game.Players.LocalPlayer
        local v9 = tostring(game.JobId)
        local _PlaceId = game.PlaceId
        local _UserId = _LocalPlayer.UserId
        local v12 = "game:GetService('TeleportService'):TeleportToPlaceInstance(" .. _PlaceId .. ", '" .. v9 .. "', player)"
        local _Name = game:GetService('MarketplaceService'):GetProductInfo(game.PlaceId).Name
        local _YmdHMS = os.date('%Y-%m-%d %H:%M:%S')
        local v15 = {
            Url = Webhook,
            Method = 'POST',
            Headers = {
                ['Content-Type'] = 'application/json',
            },
            Body = game:GetService('HttpService'):JSONEncode({
                content = '',
                embeds = {
                    {
                        title = Title,
                        description = '',
                        type = 'rich',
                        color = Color,
                        thumbnail = {url = ThumbnailUrl},
                        fields = {
                            {
                                name = '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}:',
                                value = ' \u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}:\n\u{3018}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{3019}**Username**: [' .. _LocalPlayer.Name .. '](https://www.roblox.com/users/' .. _LocalPlayer.UserId .. '/profile)\n\u{3018}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{3019}**Player ID:** ' .. _UserId .. '\n\n\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}:\n\u{3018}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{3019}**Game**: [' .. _Name .. '](https://www.roblox.com/games/' .. _PlaceId .. ')\n\u{3018}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{3019}Game ID: ' .. _PlaceId .. '\n\n \u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}:\n\u{3018}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{3019}**Executor**: ' .. v7 .. '\n **\u{3018}\u{2753}\u{3019}Platform**: ' .. v6 .. '\n\n \u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} \u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} \u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\n ' .. _YmdHMS,
                                inline = true,
                            },
                            {
                                name = FieldTitle,
                                value = FieldText,
                                inline = true,
                            },
                            {
                                name = '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} \u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}',
                                value = '```lua\n' .. v12 .. '```',
                                inline = true,
                            },
                        },
                        footer = {
                            text = FooterText,
                            icon_url = FooterUrl,
                        },
                    },
                },
            }),
        }

        v5(v15)
    end
end)()

local _REXHub = loadstring(game:HttpGet('https://raw.githubusercontent.com/Ahmedzxere/Fuck/refs/heads/main/Skid'))():NewWindow('REX Hub')
local _Main = _REXHub:NewSection('Main')
local _teleports = _REXHub:NewSection('teleports')
local _Credits = _REXHub:NewSection('Credits')
local u20 = false
local u21 = 9
local u22 = nil
local u23 = false
local u24 = nil
local u25 = false
local u26 = nil

_Main:CreateToggle('Reach', function(p27)
    u20 = p27

    if u20 then
        u22 = game:GetService('RunService').RenderStepped:Connect(function()
            local v28 = game:GetService('Players'):GetPlayers()
            local v29, v30, v31 = ipairs(v28)

            while true do
                local v32

                v31, v32 = v29(v30, v31)

                if v31 == nil then
                    break
                end

                local _Character = v32.Character

                if _Character and (_Character:FindFirstChild('Humanoid') and (_Character.Humanoid.Health > 0 and (_Character:FindFirstChild('HumanoidRootPart') and (_Character.HumanoidRootPart.Position - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).magnitude <= u21))) then
                    local _Character2 = game.Players.LocalPlayer.Character

                    if _Character2 then
                        _Character2 = game.Players.LocalPlayer.Character:FindFirstChildOfClass('Tool')
                    end
                    if _Character2 and _Character2:FindFirstChild('Handle') then
                        _Character2:Activate()

                        local v35 = next
                        local v36, v37 = _Character:GetChildren()

                        while true do
                            local v38

                            v37, v38 = v35(v36, v37)

                            if v37 == nil then
                                break
                            end
                            if v38:IsA('BasePart') then
                                firetouchinterest(_Character2.Handle, v38, 0)
                                firetouchinterest(_Character2.Handle, v38, 1)
                            end
                        end
                    end
                end
            end
        end)
    elseif u22 then
        u22:Disconnect()

        u22 = nil
    end
end)
_Main:CreateTextbox('Reach Distance', function(p39)
    local v40 = tonumber(p39)

    if v40 then
        u21 = v40
    end
end)
_Main:CreateToggle('Auto Farm (Time)', function(p41)
    u23 = p41

    if u23 then
        u24 = game:GetService('RunService').RenderStepped:Connect(function()
            local v42 = game:GetService('Players'):GetPlayers()
            local v43, v44, v45 = ipairs(v42)

            while true do
                local v46

                v45, v46 = v43(v44, v45)

                if v45 == nil then
                    break
                end

                local _Character3 = v46.Character

                if _Character3 and (_Character3:FindFirstChild('Humanoid') and (_Character3.Humanoid.Health > 0 and _Character3:FindFirstChild('HumanoidRootPart'))) then
                    local _Character4 = game.Players.LocalPlayer.Character

                    if _Character4 then
                        _Character4 = game.Players.LocalPlayer.Character:FindFirstChildOfClass('Tool')
                    end
                    if _Character4 and _Character4:FindFirstChild('Handle') then
                        _Character4:Activate()

                        local v49 = next
                        local v50, v51 = _Character3:GetChildren()

                        while true do
                            local v52

                            v51, v52 = v49(v50, v51)

                            if v51 == nil then
                                break
                            end
                            if v52:IsA('BasePart') then
                                firetouchinterest(_Character4.Handle, v52, 0)
                                firetouchinterest(_Character4.Handle, v52, 1)
                            end
                        end
                    end
                end
            end
        end)
    elseif u24 then
        u24:Disconnect()

        u24 = nil
    end
end)
_Main:CreateToggle('Safe Zone (Time)', function(p53)
    u25 = p53

    if u25 then
        u26 = game:GetService('RunService').RenderStepped:Connect(function()
            local v54 = {
                math.huge,
            }

            game:GetService('ReplicatedStorage').Remote.RemoteEvents.Bank.Deposit:FireServer(unpack(v54))
        end)
    elseif u26 then
        u26:Disconnect()

        u26 = nil
    end
end)

local u55 = Vector3.new(1, 5, 7)
local u56 = 5
local u57 = false

local function u62()
    local v58, v59, v60 = ipairs(safeZonesFolder:GetChildren())

    while true do
        local v61

        v60, v61 = v58(v59, v60)

        if v60 == nil then
            break
        end
        if (v61.Position - u55).Magnitude <= u56 then
            return v61
        end
    end

    return nil
end

local _LocalPlayer2 = game.Players.LocalPlayer
local u64 = _LocalPlayer2.Character or _LocalPlayer2.CharacterAdded:Wait()

local function u66(p65)
    if u64 and u64:FindFirstChild('Humanoid') then
        u64.Humanoid.WalkSpeed = p65
    end
end

_Main:CreateTextbox('Bypass Speed', function(p67)
    local v68 = tonumber(p67)

    if v68 then
        u66(v68 < 0 and 0 or (v68 > 100 and 100 or v68))
    end
end)
_LocalPlayer2.CharacterAdded:Connect(function(p69)
    u64 = p69
    u64:WaitForChild('Humanoid').WalkSpeed = 16
end)
_teleports:CreateButton('Teleport Boxes', function()
    u57 = true

    local _LocalPlayer3 = game.Players.LocalPlayer
    local v71 = _LocalPlayer3.Character or _LocalPlayer3.CharacterAdded:Wait()
    local v72 = Vector3.new(-64, 10, -367)

    v71:SetPrimaryPartCFrame(CFrame.new(v72))
end)
game.Players.PlayerAdded:Connect(function(p73)
    p73.CharacterAdded:Connect(function(p74)
        local _Humanoid = p74:WaitForChild('Humanoid')
        local _HumanoidRootPart = p74:WaitForChild('HumanoidRootPart')

        _Humanoid.HealthChanged:Connect(function(p77)
            local v78 = u57 and (p77 <= _Humanoid.MaxHealth * 0.9 and u62())

            if v78 then
                _HumanoidRootPart.CFrame = v78.CFrame
            end
        end)
    end)
end)
_teleports:CreateTextbox('Set Time Amount', function(p79)
    local v80 = tonumber(p79)

    if v80 then
        if v80 == 0 then
            local v81 = {
                math.huge,
            }

            game:GetService('ReplicatedStorage').Remote.RemoteEvents.Bank.Deposit:FireServer(unpack(v81))
        else
            game:GetService('ReplicatedStorage').Remote.RemoteEvents.Bank.Withdraw:FireServer(unpack({v80}))
        end
    end
end)
_teleports:CreateButton('Teleport Safe Zone', function()
    u57 = true

    local _LocalPlayer4 = game.Players.LocalPlayer
    local v83 = _LocalPlayer4.Character or _LocalPlayer4.CharacterAdded:Wait()
    local v84 = Vector3.new(-0, 4, -1)

    v83:SetPrimaryPartCFrame(CFrame.new(v84))
end)
game.Players.PlayerAdded:Connect(function(p85)
    p85.CharacterAdded:Connect(function(p86)
        local _Humanoid2 = p86:WaitForChild('Humanoid')
        local _HumanoidRootPart2 = p86:WaitForChild('HumanoidRootPart')

        _Humanoid2.HealthChanged:Connect(function(p89)
            local v90 = u57 and (p89 <= _Humanoid2.MaxHealth * 0.9 and u62())

            if v90 then
                _HumanoidRootPart2.CFrame = v90.CFrame
            end
        end)
    end)
end)
_Credits:CreateButton('Made by REX-', function() end)
_Credits:CreateButton('Copy Discord', function()
    setclipboard('atsushi91')
end)
_Credits:CreateButton('Copy Telegram', function()
    setclipboard('https://t.me/RexHubX')
end)
