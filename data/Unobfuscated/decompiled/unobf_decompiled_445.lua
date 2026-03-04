
local u1 = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()
local v2 = u1
local v3 = {
    Name = '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} TA | Hex HUB | Gui \u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}',
    LoadingTitle = 'Hex Hub',
    LoadingSubtitle = 'By HexBerat',
    ConfigurationSaving = {
        Enabled = true,
        FolderName = 'HexHubConfig',
        FileName = 'hexhub-settings',
    },
    Discord = {
        Enabled = false,
        Invite = 'noinvitelink',
        RememberJoins = true,
    },
    KeySystem = false,
}
local v4 = u1.CreateWindow(v2, v3)
local _OYUNCUPLAYER = v4:CreateTab('OYUNCU / PLAYER', 4483362458)

_OYUNCUPLAYER:CreateSection('Temel \u{d6}zellikler')
_OYUNCUPLAYER:CreateSlider({
    Name = 'Y\u{fc}r\u{fc}y\u{fc}\u{15f} H\u{131}z\u{131}',
    Range = {16, 200},
    Increment = 5,
    Suffix = 'Speed',
    CurrentValue = 16,
    Flag = 'WalkSpeed',
    Callback = function(p6)
        game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = p6
    end,
})
_OYUNCUPLAYER:CreateButton({
    Name = 'DY TEAM GE\u{c7}\u{130}P TKS TO OLMA',
    Callback = function()
        local _LocalPlayer = game.Players.LocalPlayer

        _LocalPlayer.PlayerGui.Duyurular.DYDuyuru.Visible = true

        local _Message = Instance.new('Message', workspace)

        _Message.Text = '6 SAN\u{130}YE SONRA TKS BASE G\u{130}TCEN HAZIRLAN'

        wait(6)

        _LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(3075.45, 34.01, -139.64)

        _Message:Destroy()
    end,
})
_OYUNCUPLAYER:CreateToggle({
    Name = 'Fling Hilesi (Yak\u{131}n\u{131}ndakileri U\u{e7}ur)',
    CurrentValue = false,
    Flag = 'FlingToggle',
    Callback = function(p9)
        local _RunService = game:GetService('RunService')
        local _LocalPlayer2 = game.Players.LocalPlayer
        local v12 = nil

        if p9 then
            u1:Notify({
                Title = 'Fling Aktif',
                Content = 'Yak\u{131}n\u{131}ndaki oyunculara \u{e7}arparak onlar\u{131} u\u{e7}ur!',
                Duration = 4,
            })
            _RunService.Heartbeat:Connect(function()
                local _Character = _LocalPlayer2.Character

                if _Character and _Character:FindFirstChild('HumanoidRootPart') then
                    local v14, v15, v16 = pairs(game.Players:GetPlayers())

                    while true do
                        local v17

                        v16, v17 = v14(v15, v16)

                        if v16 == nil then
                            break
                        end
                        if v17 ~= _LocalPlayer2 and v17.Character and (v17.Character:FindFirstChild('HumanoidRootPart') and (_Character.HumanoidRootPart.Position - v17.Character.HumanoidRootPart.Position).Magnitude < 5) then
                            v17.Character.HumanoidRootPart.Velocity = Vector3.new(0, 150, 0)
                        end
                    end
                end
            end)
        else
            u1:Notify({
                Title = 'Fling Kapat\u{131}ld\u{131}',
                Content = 'Art\u{131}k kimseyi u\u{e7}urmayacaks\u{131}n.',
                Duration = 3,
            })

            if v12 then
                v12:Disconnect()
            end
        end
    end,
})

local u18 = false
local u19 = nil

_OYUNCUPLAYER:CreateToggle({
    Name = 'Ara\u{e7}lara Dokununca F\u{131}rlat (Ara\u{e7} Fling)',
    CurrentValue = false,
    Flag = 'AracFling',
    Callback = function(p20)
        u18 = p20

        if u18 then
            u1:Notify({
                Title = 'Ara\u{e7} Fling Aktif!',
                Content = 'Ara\u{e7}lara dokundu\u{11f}unda f\u{131}rlat\u{131}lacak.',
                Duration = 4,
            })

            u19 = game.Players.LocalPlayer.Character.HumanoidRootPart.Touched:Connect(function(p21)
                local v22 = p21:IsDescendantOf(workspace) and p21:IsA('BasePart') and (p21.Anchored == false and p21:FindFirstAncestorWhichIsA('Model'))

                if v22 then
                    local v23, v24, v25 = pairs(v22:GetDescendants())

                    while true do
                        local v26

                        v25, v26 = v23(v24, v25)

                        if v25 == nil then
                            break
                        end
                        if v26:IsA('BasePart') then
                            v26.Velocity = Vector3.new(0, 300, 0)
                            v26.RotVelocity = Vector3.new(30, 30, 30)
                        end
                    end
                end
            end)
        elseif u19 then
            u19:Disconnect()

            u19 = nil

            u1:Notify({
                Title = 'Ara\u{e7} Fling Kapat\u{131}ld\u{131}',
                Content = 'Ara\u{e7}lara etki durduruldu.',
                Duration = 3,
            })
        end
    end,
})
_OYUNCUPLAYER:CreateToggle({
    Name = 'Adminlik Sistemi A\u{e7}',
    CurrentValue = false,
    Flag = 'AdminMode',
    Callback = function(p27)
        if p27 then
            u1:Notify({
                Title = 'Adminlik Aktif',
                Content = 'Komutlar: ;Op | ;TKS | ;ESP | ;Npc',
                Duration = 5,
            })
            game.Players.LocalPlayer.Chatted:Connect(function(p28)
                if p28 == ';Op' then
                    local v29 = {
                        '8m',
                        '9m',
                        '2m',
                        '908k',
                    }

                    game.Players.LocalPlayer.PlayerGui.Frames.Market.Onur.Text = v29[math.random(1, #v29)]
                elseif p28 == ';TKS' then
                    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(3072.37, 34.01, -128.6)
                elseif p28 == ';ESP' then
                    local v30, v31, v32 = pairs(game.Players:GetPlayers())

                    while true do
                        local v33

                        v32, v33 = v30(v31, v32)

                        if v32 == nil then
                            break
                        end
                        if v33 ~= game.Players.LocalPlayer then
                            local _BillboardGui = Instance.new('BillboardGui', v33.Character:WaitForChild('Head'))

                            _BillboardGui.Size = UDim2.new(0, 100, 0, 40)
                            _BillboardGui.AlwaysOnTop = true

                            local _TextLabel = Instance.new('TextLabel', _BillboardGui)

                            _TextLabel.Text = v33.Name
                            _TextLabel.Size = UDim2.new(1, 0, 1, 0)
                            _TextLabel.BackgroundTransparency = 1
                            _TextLabel.TextColor3 = Color3.fromRGB(255, 0, 0)
                        end
                    end
                elseif p28 == ';Npc' then
                    local v36 = game.Workspace.Karetemiz:Clone()

                    v36.Parent = workspace

                    v36.Humanoid:MoveTo(Vector3.new(math.random(3000, 3100), 35, math.random(-140, -120)))
                    game:GetService('StarterGui'):SetCore('ChatMakeSystemMessage', {
                        Text = 'Ben NPC oldum, etrafta dolan\u{131}yorum!',
                        Color = Color3.fromRGB(0, 255, 0),
                        Font = Enum.Font.GothamBold,
                    })
                end
            end)
        end
    end,
})

local _Scriptler = v4:CreateTab('Scriptler', 4483362458)

_Scriptler:CreateSection('Haz\u{131}r Scriptler')
_Scriptler:CreateButton({
    Name = 'T\u{dc}RK ASKER OYUNU',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/sahdhsjdjfj/T-rk-asker-oyunj/refs/heads/main/ADAMKRALV.2TURKASKEROOYUNUSCR%C4%B0PTTEAM'))()
    end,
})
_Scriptler:CreateButton({
    Name = 'ADAM KRAL TA HUB',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/sahdhsjdjfj/Ta-i-in-/refs/heads/main/TaHubAdamkralYeniHubV.1HUB'))()
    end,
})
_Scriptler:CreateButton({
    Name = 'TEAM CHANGER',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/bumble33/123321/refs/heads/main/45163'))()
    end,
})

local _lFarm = v4:CreateTab('\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{c7}\u{f6}l Farm\u{131}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}', 4483362458)

_lFarm:CreateSection('NPC Farm')
_lFarm:CreateButton({
    Name = '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} \u{c7}\u{f6}l Auto-Farm Ba\u{15f}lat \u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}',
    Callback = function()
        loadstring(game:HttpGet('https://rawscripts.net/raw/Universal-Script-Show-NPCs-7828'))()
        loadstring(game:HttpGet('https://rawscripts.net/raw/Universal-Script-Avto-Kill-all-npc-38774'))()

        local _Message2 = Instance.new('Message', workspace)

        _Message2.Text = 'NPC YANINA G\u{130}T AMA S\u{130}LAH ALMA, SADECE Y\u{dc}R\u{dc}'

        wait(5)
        _Message2:Destroy()
    end,
})
_lFarm:CreateButton({
    Name = '\u{fffd}\u{f6}l G\u{f6}revini Ba\u{15f}lat',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/KaanFriztche/Open-source-/refs/heads/main/\u{c7}\u{f6}lFarm'))()
    end,
})

local _Dier = v4:CreateTab('\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Di\u{11f}er', 4483362458)

_Dier:CreateSection('Ara\u{e7}lar ve Konsol')
_Dier:CreateButton({
    Name = 'Infinite Yield (Komut Konsolu)',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source'))()
    end,
})

local v41 = u1

u1.Notify(v41, {
    Title = 'Hex Hub Aktif!',
    Content = "T\u{fc}m sekmeler Rayfield'e entegre edildi.",
    Duration = 4,
})
