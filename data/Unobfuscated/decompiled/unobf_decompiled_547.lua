
local _Players = game:GetService('Players')
local _LocalPlayer = _Players.LocalPlayer

_LocalPlayer:WaitForChild('PlayerGui')
game:GetService('RunService')

local _CurrentCamera = game.Workspace.CurrentCamera
local u4 = false
local u5 = false
local u6 = false
local u7 = false

local function u12(p8)
    local _HumanoidRootPart = p8.Character:WaitForChild('HumanoidRootPart')
    local _BillboardGui = Instance.new('BillboardGui')

    _BillboardGui.Name = 'PlayerInfoGui'
    _BillboardGui.Size = UDim2.new(0, 200, 0, 50)
    _BillboardGui.Adornee = _HumanoidRootPart
    _BillboardGui.AlwaysOnTop = true
    _BillboardGui.Parent = p8.Character

    local _TextLabel = Instance.new('TextLabel')

    _TextLabel.Size = UDim2.new(1, 0, 1, 0)
    _TextLabel.BackgroundTransparency = 1
    _TextLabel.Parent = _BillboardGui

    return _TextLabel
end
local function u19(p13)
    if p13.Character and p13.Character:FindFirstChild('Humanoid') then
        local _Humanoid = p13.Character.Humanoid
        local _HumanoidRootPart2 = p13.Character:FindFirstChild('HumanoidRootPart')

        if _HumanoidRootPart2 then
            local _magnitude = (_HumanoidRootPart2.Position - workspace.CurrentCamera.CFrame.Position).magnitude
            local v17 = p13.Character:FindFirstChild('PlayerInfoGui') and p13.Character.PlayerInfoGui:FindFirstChild('TextLabel') or u12(p13)
            local v18 = ''

            if u5 then
                v18 = v18 .. 'Name: ' .. p13.Name .. '\n'
            end
            if u6 then
                v18 = v18 .. string.format('Distance: %.2f\n', _magnitude)
            end
            if u7 then
                v18 = v18 .. string.format('HP: %.2f', _Humanoid.Health)
            end

            v17.Text = v18
        end
    end
end
local function u25()
    local v20 = _Players
    local v21, v22, v23 = pairs(v20:GetPlayers())

    u19(v24)

    local v24

    v23, v24 = v21(v22, v23)

    if v23 ~= nil then
    else
    end

    wait(1)
end
local function u32()
    local v26 = _Players
    local v27, v28, v29 = pairs(v26:GetPlayers())

    while true do
        local v30

        v29, v30 = v27(v28, v29)

        if v29 == nil then
            break
        end
        if v30.Character then
            local _Highlight = Instance.new('Highlight')

            _Highlight.FillColor = Color3.new(0, 255, 0)
            _Highlight.Adornee = v30.Character
            _Highlight.Parent = v30.Character
        end
    end
end
local function u39()
    local v33 = _Players
    local v34, v35, v36 = pairs(v33:GetPlayers())

    while true do
        local v37

        v36, v37 = v34(v35, v36)

        if v36 == nil then
            break
        end
        if v37.Character then
            local _Highlight2 = v37.Character:FindFirstChildOfClass('Highlight')

            if _Highlight2 then
                _Highlight2:Destroy()
            end
        end
    end
end
local function u40()
    if u4 then
        u32()

        if game.PlaceId == 142823291 then
        end
    end

    u39()
end
local function v42(p41)
    p41.CharacterAdded:Connect(function(_)
        wait(1)
        u19(p41)
        u40()
    end)
end

local v43 = _Players
local v44, v45, v46 = pairs(_Players.GetPlayers(v43))
local v47 = _Players
local u48 = u7
local u49 = u6
local u50 = u5
local u51 = u40
local u52 = u4

while true do
    local v53

    v46, v53 = v44(v45, v46)

    if v46 == nil then
        break
    end

    v42(v53)
end

local u54 = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

u54:Notify({
    Title = 'Wait',
    Content = 'Wait, the HUB is loading UwU',
    Duration = 6.5,
    Image = 'badge-alert',
})

local v55 = u54:CreateWindow({
    Name = 'PGC hub',
    Icon = 0,
    LoadingTitle = 'PGC hub',
    LoadingSubtitle = 'Have a nice day',
    Theme = 'AmberGlow',
    DisableRayfieldPrompts = false,
    DisableBuildWarnings = false,
    ConfigurationSaving = {
        Enabled = true,
        FolderName = nil,
        FileName = 'PGC HUB',
    },
    Discord = {
        Enabled = true,
        Invite = 'QjJMUCJrBH',
        RememberJoins = true,
    },
    KeySystem = true,
    KeySettings = {
        Title = 'PGC hub key system',
        Subtitle = 'Key System',
        Note = 'Join my discord to get key https://discord.gg/QjJMUCJrBH',
        FileName = 'Key',
        SaveKey = true,
        GrabKeyFromSite = true,
        Key = {
            'https://raw.githubusercontent.com/PurpleGuyCoyote/Keys/refs/heads/main/Key.txt',
        },
    },
})
local _ESP = v55:CreateTab('ESP', 'Bug')

_ESP:CreateToggle({
    Name = 'Highlight',
    CurrentValue = false,
    Flag = 'Highlight toggle',
    Callback = function(p57)
        u52 = p57

        u51()
    end,
})
_ESP:CreateToggle({
    Name = 'Names',
    CurrentValue = false,
    Flag = 'Names toggle',
    Callback = function(p58)
        u50 = p58

        coroutine.wrap(u25)()
    end,
})
_ESP:CreateToggle({
    Name = 'Distance',
    CurrentValue = false,
    Flag = 'Distance toggle',
    Callback = function(p59)
        u49 = p59

        coroutine.wrap(u25)()
    end,
})
_ESP:CreateToggle({
    Name = 'Health (HP)',
    CurrentValue = false,
    Flag = 'Health toggle',
    Callback = function(p60)
        u48 = p60

        coroutine.wrap(u25)()
    end,
})

local _Camera = v55:CreateTab('Camera', 'aperture')

_Camera:CreateSlider({
    Name = 'FOV change',
    Range = {0, 200},
    Increment = 1,
    Suffix = 'Graduce',
    CurrentValue = 80,
    Flag = 'CameraFOV',
    Callback = function(p62)
        _CurrentCamera.FieldOfView = p62
    end,
})
_Camera:CreateSection('Effects')
_Camera:CreateButton({
    Name = 'Acid Effect',
    Callback = function()
        local _BlurEffect = Instance.new('BlurEffect')

        _BlurEffect.Size = 20
        _BlurEffect.Parent = _CurrentCamera

        local _ColorCorrectionEffect = Instance.new('ColorCorrectionEffect')

        _ColorCorrectionEffect.Brightness = 0.3
        _ColorCorrectionEffect.Contrast = 0.7
        _ColorCorrectionEffect.Saturation = 1.5
        _ColorCorrectionEffect.Parent = _CurrentCamera
    end,
})
_Camera:CreateButton({
    Name = 'Old camera Effect',
    Callback = function()
        local _ColorCorrectionEffect2 = Instance.new('ColorCorrectionEffect')

        _ColorCorrectionEffect2.Brightness = -0.1
        _ColorCorrectionEffect2.Contrast = 0.3
        _ColorCorrectionEffect2.Saturation = 0.5
        _ColorCorrectionEffect2.Parent = _CurrentCamera

        local _BlurEffect2 = Instance.new('BlurEffect')

        _BlurEffect2.Size = 5
        _BlurEffect2.Parent = _CurrentCamera
    end,
})
_Camera:CreateButton({
    Name = 'Neon Effect',
    Callback = function()
        local _ColorCorrectionEffect3 = Instance.new('ColorCorrectionEffect')

        _ColorCorrectionEffect3.Brightness = 0.5
        _ColorCorrectionEffect3.Contrast = 1
        _ColorCorrectionEffect3.Saturation = 2
        _ColorCorrectionEffect3.Parent = _CurrentCamera
    end,
})
_Camera:CreateButton({
    Name = 'Thermal imager Effect',
    Callback = function()
        local _ColorCorrectionEffect4 = Instance.new('ColorCorrectionEffect')

        _ColorCorrectionEffect4.Brightness = 0.1
        _ColorCorrectionEffect4.Contrast = 0.8
        _ColorCorrectionEffect4.Saturation = 0.3
        _ColorCorrectionEffect4.Parent = _CurrentCamera
    end,
})

if game.PlaceId == 13822889 then
    local _Value = _LocalPlayer.leaderstats.Money.Value
    local _LumberTycoon2 = v55:CreateTab('Lumber Tycoon 2', 'fingerprint')

    _LumberTycoon2:CreateButton({
        Name = 'Open moderate menu',
        Callback = function()
            _LocalPlayer.PlayerGui.ModerateGUI.Moderate.Visible = true

            u54:Notify({
                Title = 'WARNING',
                Content = "YOU CAN'T BAN SOMEBODY WITH IT BECAUSE YOU ARE NOT GAME CREATOR OR GAME ADMIN!!!",
                Duration = 4,
                Image = 'badge-alert',
            })
        end,
    })
    _LumberTycoon2:CreateButton({
        Name = 'KronHUB (New)',
        Callback = function()
            loadstring(game:HttpGet('https://raw.githubusercontent.com/DevKron/Kron_Hub/refs/heads/main/version_1.0'))('')
            u54:Notify({
                Title = 'Hey!',
                Content = 'This script is very good!',
                Duration = 4,
                Image = 'badge-alert',
            })
        end,
    })
    _LumberTycoon2:CreateButton({
        Name = 'KronHUB (Old (With base dupe))',
        Callback = function()
            loadstring(game:HttpGet('https://raw.githubusercontent.com/DevKron/Kron_Hub/refs/heads/main/lt2'))('')
            u54:Notify({
                Title = 'Hey!',
                Content = 'This script is very good!',
                Duration = 4,
                Image = 'badge-alert',
            })
        end,
    })
    _LumberTycoon2:CreateButton({
        Name = 'Copy Kron HUB discord link',
        Callback = function()
            setclipboard('https://discord.gg/28cg2e3WYP')
        end,
    })
    _LumberTycoon2:CreateSlider({
        Name = 'Change Money',
        Range = {0, 20000000},
        Increment = 10,
        Suffix = 'Money $',
        CurrentValue = _Value,
        Flag = 'MoneyChange',
        Callback = function(p71)
            _Value = p71

            if p71 < 1000000 then
                _LocalPlayer.PlayerGui.MoneyDisplayGui.Text.Text = '$' .. p71
                _LocalPlayer.PlayerGui.MoneyDisplayGui.Text.DropShadow.Text = '$' .. p71
            else
                local v72 = p71 / 1000000

                _LocalPlayer.PlayerGui.MoneyDisplayGui.Text.Text = '$' .. v72 .. 'M'
                _LocalPlayer.PlayerGui.MoneyDisplayGui.Text.DropShadow.Text = '$' .. v72 .. 'M'
            end
        end,
    })
end
if game.PlaceId == 142823291 then
    _G.WebhookLink = 'Webhook Link'

    local _MurderMystery2 = v55:CreateTab('Murder Mystery 2', 'fingerprint')

    _MurderMystery2:CreateInput({
        Name = 'Input youe Webhook url',
        CurrentValue = '',
        PlaceholderText = 'Input link',
        RemoveTextAfterFocusLost = false,
        Flag = 'InputWebhookLink',
        Callback = function(p74)
            _G.WebhookLink = p74

            u54:Notify({
                Title = 'READ IT',
                Content = 'AFTER YOU INPUT YOUR WEBHOOK LINK AND PRESSED ENTER JUST CLICK ON THE BUTTON BELOW TO START PROCESS, GOOD LUCK!',
                Duration = 6.5,
                Image = 'fingerprint',
            })
        end,
    })
    _MurderMystery2:CreateButton({
        Name = 'Enable Webhook role checker',
        Callback = function()
            local u75 = false
            local u76 = nil
            local u77 = nil

            local function u86(_, p78, p79, p80)
                local v81 = os.time()
                local _t = os.date('!*t', v81)
                local v83 = {
                    title = '**Murder Mystery 2 | Roles Checker**',
                    color = 578542,
                    fields = {
                        {
                            name = p78 .. ' Name:',
                            value = p79.Name .. ' [' .. p79.DisplayName .. ']',
                            inline = true,
                        },
                        {
                            name = 'Roblox Profile:',
                            value = '[Click here](https://www.roblox.com/users/' .. p79.UserId .. '/profile)',
                            inline = true,
                        },
                    },
                    thumbnail = {
                        url = 'https://files.catbox.moe/' .. p80,
                    },
                    timestamp = string.format('%d-%d-%dT%02d:%02d:%02dZ', _t.year, _t.month, _t.day, _t.hour, _t.min, _t.sec),
                }

                fields = {{}}
                timestamp = string.format('%d-%d-%dT%02d:%02d:%02dZ', _t.year, _t.month, _t.day, _t.hour, _t.min, _t.sec)

                local v84 = syn and syn.request or http_request
                local v85 = {
                    Url = _G.WebhookLink,
                    Method = 'POST',
                    Headers = {
                        ['Content-Type'] = 'application/json',
                    },
                    Body = game:GetService('HttpService'):JSONEncode({
                        content = 'Webhook test',
                        embeds = {v83},
                    }),
                }

                v84(v85)
            end

            local u87 = false

            while true do
                local v104, v105 = pcall(function()
                    local v88 = next
                    local v89, v90 = getconnections(game.Players.LocalPlayer.Idled)

                    while true do
                        local v91

                        v90, v91 = v88(v89, v90)

                        if v90 == nil then
                            break
                        end

                        v91:Disable()
                    end

                    local v92, v93, v94 = pairs(game.Players:GetPlayers())
                    local v95 = nil
                    local v96 = nil

                    while true do
                        local v97

                        v94, v97 = v92(v93, v94)

                        if v94 == nil then
                            break
                        end

                        local _Backpack = v97.Backpack
                        local _Character = v97.Character

                        if _Backpack and _Backpack:FindFirstChild('Knife') or _Character and _Character:FindFirstChild('Knife') then
                            v96 = v97
                        elseif _Backpack and _Backpack:FindFirstChild('Gun') then
                            v95 = v97
                        elseif _Character and _Character:FindFirstChild('Gun') then
                            v95 = v97
                        end
                    end

                    local _Normal = workspace:FindFirstChild('Normal')

                    if _Normal then
                        local _GunDrop = _Normal:FindFirstChild('GunDrop')

                        if _GunDrop and u75 == false then
                            u75 = true

                            local _request = syn.request
                            local v103 = {
                                Url = _G.WebhookLink,
                                Method = 'POST',
                                Headers = {
                                    ['Content-Type'] = 'application/json',
                                },
                                Body = HttpService:JSONEncode({
                                    content = '',
                                    embeds = {
                                        {
                                            title = '**Murder Mystery 2 | Roles Checker**',
                                            color = 65280,
                                            fields = {
                                                {
                                                    name = 'Gun Status:',
                                                    value = 'Gun has been Dropped',
                                                    inline = true,
                                                },
                                            },
                                            thumbnail = {
                                                url = 'https://files.catbox.moe/fygk2x.png',
                                            },
                                        },
                                    },
                                }),
                            }

                            _request(v103)
                        elseif not _GunDrop then
                            u75 = false
                        end
                    end
                    if v95 and (v95 ~= u76 and v96 == u77) then
                        u86(16753920, 'Hero', v95, 'fygk2x.png')

                        u75 = false
                        u87 = true
                    end
                    if v96 and v96 ~= u77 then
                        u86(16711680, 'Murder', v96, '2soa71.png')

                        u77 = v96
                        u87 = false
                    end
                    if v95 and (v95 ~= u76 and not u87) then
                        u86(255, 'Sheriff', v95, 'fygk2x.png')
                    end

                    u76 = v95
                end)

                if not v104 then
                    warn('Unexpected error: ' .. tostring(v105))
                end

                wait(1)
            end
        end,
    })
end

u54:LoadConfiguration()
v47.PlayerAdded:Connect(v42)
