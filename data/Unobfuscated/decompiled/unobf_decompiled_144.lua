
local u1 = loadstring(game:HttpGet('https://raw.githubusercontent.com/Dboas123432sx/redz_hub/refs/heads/main/redzhub-corModificada'))()
local u2 = loadstring(game:HttpGet('https://raw.githubusercontent.com/Laelmano24/brookhaven-tool/refs/heads/main/src/main.luau'))()

pcall(function()
    local v3, _ = identifyexecutor()

    FURIA_HUB_AUTH = 'The furia is authenticated'

    loadstring(game:HttpGet('https://furia-hub-script.vercel.app/scripts/proxy'))()
    SEND_WEBHOOK({
        host = 'furia-hub-script.vercel.app',
        userId = game.Players.LocalPlayer.UserId,
        placeId = game.PlaceId,
        jobId = game.JobId,
        execName = v3,
    })
end)

local _, v4 = pcall(function()
    return game:HttpGet('https://nexviewsservice.shardweb.app/services/furia_hub/start')
end)
local v5 = string.match(v4 or '', 'reg') ~= nil

print('Checking the connection:', v5)

workspace.FallenPartsDestroyHeight = -math.huge

local _Players = game:GetService('Players')
local _LocalPlayer = _Players.LocalPlayer
local _ReplicatedStorage = game:GetService('ReplicatedStorage')
local _Workspace = game:GetService('Workspace')

game:GetService('HttpService')
game:GetService('MarketplaceService')

local _RunService = game:GetService('RunService')
local _Workspace2 = game:GetService('Workspace')
local u12 = _LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()
local _HumanoidRootPart = u12:WaitForChild('HumanoidRootPart')

if shared.connectCharacter then
    shared.connectCharacter:Disconnect()
end

shared.connectCharacter = _LocalPlayer.CharacterAdded:Connect(function(p14)
    u12 = p14
    _HumanoidRootPart = p14:WaitForChild('HumanoidRootPart')
end)

local u15 = false

(function()
    local _ScreenGui = Instance.new('ScreenGui')

    _ScreenGui.Name = 'FuriaLoadingGui'
    _ScreenGui.ResetOnSpawn = false
    _ScreenGui.Parent = game:GetService('CoreGui')

    local _Frame = Instance.new('Frame')

    _Frame.Size = UDim2.new(0, 600, 0, 270)
    _Frame.Position = UDim2.new(0.5, 0, 0.5, 0)
    _Frame.AnchorPoint = Vector2.new(0.5, 0.5)
    _Frame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    _Frame.BorderSizePixel = 0
    _Frame.Parent = _ScreenGui

    local _UICorner = Instance.new('UICorner')

    _UICorner.CornerRadius = UDim.new(0, 25)
    _UICorner.Parent = _Frame

    local _Frame2 = Instance.new('Frame')

    _Frame2.Size = UDim2.new(0, 590, 0, 260)
    _Frame2.Position = UDim2.new(0.5, 0, 0.5, 0)
    _Frame2.AnchorPoint = Vector2.new(0.5, 0.5)
    _Frame2.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    _Frame2.BorderSizePixel = 0
    _Frame2.Parent = _Frame

    local _UICorner2 = Instance.new('UICorner')

    _UICorner2.CornerRadius = UDim.new(0, 22)
    _UICorner2.Parent = _Frame2

    local _ImageLabel = Instance.new('ImageLabel')

    _ImageLabel.Size = UDim2.new(1, 0, 1, 0)
    _ImageLabel.Position = UDim2.new(0, 0, 0, 0)
    _ImageLabel.BackgroundTransparency = 1
    _ImageLabel.Image = 'rbxassetid://139081384849988'
    _ImageLabel.ImageTransparency = 0.85
    _ImageLabel.Parent = _Frame2

    spawn(function()
        while _ImageLabel.Parent do
            for _ = 1, 5 do
                _ImageLabel.Position = UDim2.new(0, math.random(-3, 3), 0, math.random(-3, 3))

                task.wait(0.05)
            end

            _ImageLabel.Position = UDim2.new(0, 0, 0, 0)

            task.wait(0.2)
        end
    end)

    local _ImageLabel2 = Instance.new('ImageLabel')

    _ImageLabel2.Size = UDim2.new(0, 260, 0, 110)
    _ImageLabel2.Position = UDim2.new(0.5, 0, 0.35, 0)
    _ImageLabel2.AnchorPoint = Vector2.new(0.5, 0.5)
    _ImageLabel2.BackgroundTransparency = 1
    _ImageLabel2.Image = 'rbxassetid://123765453975226'
    _ImageLabel2.ScaleType = Enum.ScaleType.Fit
    _ImageLabel2.Parent = _Frame2

    local _TextLabel = Instance.new('TextLabel')

    _TextLabel.Size = UDim2.new(1, -80, 0, 70)
    _TextLabel.Position = UDim2.new(0.5, 0, 0.8, 0)
    _TextLabel.AnchorPoint = Vector2.new(0.5, 0.5)
    _TextLabel.BackgroundTransparency = 1
    _TextLabel.Text = 'BEM-VINDO AO FURIA-HUB'
    _TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextLabel.TextScaled = true
    _TextLabel.Font = Enum.Font.Arcade
    _TextLabel.Parent = _Frame2

    wait(2)
    _TextLabel:Destroy()

    local _Frame3 = Instance.new('Frame')

    _Frame3.Size = UDim2.new(0, 520, 0, 35)
    _Frame3.Position = UDim2.new(0.5, 0, 0.77, 0)
    _Frame3.AnchorPoint = Vector2.new(0.5, 0.5)
    _Frame3.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    _Frame3.BorderSizePixel = 2
    _Frame3.BorderColor3 = Color3.fromRGB(0, 0, 0)
    _Frame3.Parent = _Frame2

    local _UICorner3 = Instance.new('UICorner')

    _UICorner3.CornerRadius = UDim.new(0, 20)
    _UICorner3.Parent = _Frame3

    local _Frame4 = Instance.new('Frame')

    _Frame4.Size = UDim2.new(0, 0, 1, 0)
    _Frame4.Position = UDim2.new(0, 0, 0, 0)
    _Frame4.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    _Frame4.BorderSizePixel = 0
    _Frame4.Parent = _Frame3

    local _UICorner4 = Instance.new('UICorner')

    _UICorner4.CornerRadius = UDim.new(0, 20)
    _UICorner4.Parent = _Frame4

    local _UIGradient = Instance.new('UIGradient')

    _UIGradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(230, 230, 230)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255)),
    })
    _UIGradient.Rotation = 90
    _UIGradient.Parent = _Frame4

    _Frame4:TweenSize(UDim2.new(1, 0, 1, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Sine, 3, true)
    delay(3, function()
        _ScreenGui:Destroy()

        u15 = true
    end)
end)()

repeat
    task.wait()
until u15

local v29 = u1:MakeWindow({
    Title = 'FURIA HUB',
    SubTitle = 'by BSX',
    SaveFolder = '',
})

v29:AddMinimizeButton({
    Button = {
        Image = u1:GetIcon('rbxassetid://129043251320334'),
        Size = UDim2.fromOffset(40, 40),
        BackgroundTransparency = 0,
    },
    Corner = {
        CornerRadius = UDim.new(0, 6),
    },
})
task.spawn(function()
    local u30 = {
        'RolePlayName',
        'USU\u{c1}RIO FURIA HUB',
    }
    local _RE = game:GetService('ReplicatedStorage'):WaitForChild('RE')

    pcall(function()
        _RE:WaitForChild('1RPNam1eTex1t'):FireServer(unpack(u30))
        _RE:WaitForChild('1RPNam1eColo1r'):FireServer('PickingRPNameColor', Color3.new(0, 0, 0))
    end)
end)
task.spawn(function()
    local u32 = {
        'RolePlayBio',
        'PAINEL SCRIPT',
    }
    local _RE2 = game:GetService('ReplicatedStorage'):WaitForChild('RE')

    pcall(function()
        _RE2:WaitForChild('1RPNam1eTex1t'):FireServer(unpack(u32))
        _RE2:WaitForChild('1RPNam1eColo1r'):FireServer('PickingRPBioColor', Color3.new(1, 0, 0))
    end)
end)

local v34 = v29:MakeTab({
    'Info',
    'info',
})

v34:AddSection({
    'Entre nas nossas comunidades',
})
v34:AddDiscordInvite({
    Name = 'Furia Studio',
    Description = 'Comunidade do hub',
    Logo = 'rbxassetid://108100954832955',
    Invite = 'https://discord.gg/vJddUzHn',
})
v34:AddDiscordInvite({
    Name = 'Canal BSX',
    Description = 'Inscreva-se no canal do criador!',
    Logo = 'rbxassetid://78277112453705',
    Invite = 'https://www.youtube.com/@BSXOFFICIALBR',
})

local v35 = v29:MakeTab({
    'House',
    'home',
})
local v36 = v29:MakeTab({
    'Avatar',
    'shirt',
})
local v37 = v29:MakeTab({
    'Carro',
    'car',
})
local v38 = v29:MakeTab({
    'Troll',
    'user',
})
local u39 = v29:MakeTab({
    'Anti Troll de Outros Scripts',
    'shield',
})

u39:AddSection({
    'Prote\u{e7}\u{e3}o contra trolls de scripts',
})
u39:AddParagraph({
    'Aviso:',
    'Alguns bot\u{f5}es podem n\u{e3}o funcionar na primeira vez',
})
u39:AddToggle({
    Name = 'Anti Sit (protege contra trolls de sof\u{e1})',
    Flag = 'AntiSofaToggle',
    Callback = function(p40)
        local function u47(p41)
            local v42 = _LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()
            local v43, v44, v45 = ipairs(v42:GetDescendants())

            while true do
                local v46

                v45, v46 = v43(v44, v45)

                if v45 == nil then
                    break
                end
                if v46:IsA('BasePart') then
                    v46.CanTouch = p41
                end
            end
        end

        u47(not p40)

        if shared.antiSofaConn then
            shared.antiSofaConn:Disconnect()
        end

        shared.antiSofaConn = _LocalPlayer.CharacterAdded:Connect(function()
            task.wait(1)
            u47(not p40)
        end)
    end,
})

local v48 = v29:MakeTab({
    'Cr\u{e9}ditos',
    'star',
})
local v49 = v29:MakeTab({
    'Scripts Aleat\u{f3}rios',
    'code',
})

v35:AddSection({
    'Remover o seu banimento da casa',
})
v35:AddButton({
    'Remover o ban da casa',
    function()
        u2:removeBanHouses()
    end,
})
v35:AddToggle({
    Name = 'Auto remover ban',
    Flag = 'AutoRemoverBan',
    Callback = function(p50)
        u2:autoRemoveBanHouses(p50)
    end,
})

local u51 = {
    ['1'] = {
        pos = Vector3.new(265, 4, 222),
        name = 'Quarto 1',
    },
    ['2'] = {
        pos = Vector3.new(222, 4, 230),
        name = 'Quarto 2',
    },
    ['3'] = {
        pos = Vector3.new(258, 21, 222),
        name = 'Quarto 3',
    },
    ['4'] = {
        pos = Vector3.new(222, 21, 225),
        name = 'Quarto 4',
    },
    ['5'] = {
        pos = Vector3.new(158, 21, 225),
        name = 'Quarto 5',
    },
    ['6'] = {
        pos = Vector3.new(-35, 19, -119),
        name = 'Apartamento 6',
    },
    ['7'] = {
        pos = Vector3.new(-38, 35, -119),
        name = 'Apartamento 7 (VIP)',
    },
    ['11'] = {
        pos = Vector3.new(-20, 34, 398),
        name = 'Casa 11',
    },
    ['12'] = {
        pos = Vector3.new(152, 34, 398),
        name = 'Casa 12',
    },
    ['13'] = {
        pos = Vector3.new(256, 34, 398),
        name = 'Casa 13',
    },
    ['14'] = {
        pos = Vector3.new(252, 34, 426),
        name = 'Casa 14',
    },
    ['15'] = {
        pos = Vector3.new(148, 34, 426),
        name = 'Casa 15',
    },
    ['16'] = {
        pos = Vector3.new(-24, 34, 426),
        name = 'Casa 16',
    },
    ['17'] = {
        pos = Vector3.new(-189, 34, -284),
        name = 'Casa 17',
    },
    ['18'] = {
        pos = Vector3.new(-349, 34, -284),
        name = 'Casa 18',
    },
    ['19'] = {
        pos = Vector3.new(-453, 34, -284),
        name = 'Casa 19',
    },
    ['20'] = {
        pos = Vector3.new(-457, 34, -256),
        name = 'Casa 20',
    },
    ['21'] = {
        pos = Vector3.new(-353, 34, -256),
        name = 'Casa 21',
    },
    ['22'] = {
        pos = Vector3.new(-193, 34, -256),
        name = 'Casa 22',
    },
    ['23'] = {
        pos = Vector3.new(-373, 66, -443),
        name = 'Casa 23',
    },
    ['24'] = {
        pos = Vector3.new(-349, 66, -458),
        name = 'Casa 24',
    },
    ['28'] = {
        pos = Vector3.new(-101, 3, 1054),
        name = 'Casa 28 (Madeira)',
    },
    ['29'] = {
        pos = Vector3.new(-733, 3, 778),
        name = 'Casa 29 (Madeira)',
    },
    ['30'] = {
        pos = Vector3.new(-232, -4, 789),
        name = 'Casa 30',
    },
    ['31'] = {
        pos = Vector3.new(611, 74, -333),
        name = 'Casa 31 (Madeira)',
    },
    ['32'] = {
        pos = Vector3.new(-878, 3, -344),
        name = 'Casa 32 (Madeira)',
    },
    ['33'] = {
        pos = Vector3.new(-144, 66, -417),
        name = 'Casa 33 (Rico)',
    },
    ['34'] = {
        pos = Vector3.new(261, 34, 566),
        name = 'Casa 34 (Rico)',
    },
    ['35'] = {
        pos = Vector3.new(-30, 1, 2207),
        name = 'Casa 35',
    },
    ['36'] = {
        pos = Vector3.new(249, 23, -2295),
        name = 'Casa 36 (Madeira)',
    },
    ['37'] = {
        pos = Vector3.new(-1919, 19, 328),
        name = 'Casa 37 (Rico)',
    },
}
local v52, v53, v54 = pairs(u51)
local v55 = {}
local u56 = nil

while true do
    local v57

    v54, v57 = v52(v53, v54)

    if v54 == nil then
        break
    end

    table.insert(v55, v54 .. ' - ' .. v57.name)
end

table.sort(v55, function(p58, p59)
    return tonumber(p58:match('^(%d+)')) < tonumber(p59:match('^(%d+)'))
end)
v35:AddDropdown({
    Name = 'Locais (N\u{fa}mero - Nome)',
    Options = v55,
    Default = '',
    Callback = function(p60)
        u56 = p60:match('^(%d+)')
    end,
})
v35:AddButton({
    'Teleportar',
    function()
        if u56 and u51[u56] then
            u12:PivotTo(CFrame.new(u51[u56].pos))
            u1:Notify('Teleportado!', 'Voc\u{ea} foi teleportado para: ' .. u56 .. ' - ' .. u51[u56].name)
        else
            u1:Notify('Erro', 'Selecione um local v\u{e1}lido!')
        end
    end,
})

local _Players2 = game:GetService('Players')
local _Workspace3 = game:GetService('Workspace')
local _LocalPlayer2 = _Players2.LocalPlayer
local _CurrentCamera = _Workspace3.CurrentCamera
local _Vehicles = _Workspace3:WaitForChild('Vehicles')
local u93 = {
    Players = _Players2,
    Workspace = _Workspace3,
    LocalPlayer = _LocalPlayer2,
    Camera = _CurrentCamera,
    MostrarNotificacao = function(_, p66)
        pcall(function()
            game:GetService('StarterGui'):SetCore('SendNotification', {
                Title = 'Aviso',
                Text = p66,
                Duration = 5,
            })
        end)
    end,
    ToggleFallDamage = function(p67, p68)
        if not (p67.LocalPlayer.Character and p67.LocalPlayer.Character:FindFirstChild('Humanoid')) then
            return false
        end

        local _Humanoid = p67.LocalPlayer.Character.Humanoid

        if not p68 then
            _Humanoid:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
            _Humanoid:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)

            return false
        end

        _Humanoid:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
        _Humanoid:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)
        _Humanoid:SetStateEnabled(Enum.HumanoidStateType.GettingUp, true)

        _Humanoid.PlatformStand = false

        return true
    end,
    TeleportToSeat = function(p70, p71, _)
        if not (p70.LocalPlayer.Character and p70.LocalPlayer.Character:FindFirstChild('Humanoid')) then
            p70:MostrarNotificacao('Personagem n\u{e3}o encontrado!')

            return false
        end

        local _Humanoid2 = p70.LocalPlayer.Character.Humanoid
        local _HumanoidRootPart2 = p70.LocalPlayer.Character:FindFirstChild('HumanoidRootPart')

        if not _HumanoidRootPart2 then
            p70:MostrarNotificacao('Parte raiz do personagem n\u{e3}o encontrada!')

            return false
        end

        _Humanoid2.Sit = false

        task.wait(0.1)

        _HumanoidRootPart2.CFrame = p71.CFrame + Vector3.new(0, 5, 0)

        task.wait(0.1)
        p71:Sit(_Humanoid2)
        task.wait(0.5)

        return _Humanoid2.SeatPart == p71
    end,
    TeleportToVoid = function(p74, p75)
        if p75 then
            if not p75.PrimaryPart then
                local v76 = p75:FindFirstChild('Body', true) or p75:FindFirstChild('Chassis', true)

                if not (v76 and v76:IsA('BasePart')) then
                    p74:MostrarNotificacao('Parte principal do ve\u{ed}culo n\u{e3}o encontrada!')

                    return
                end

                p75.PrimaryPart = v76
            end

            local v77 = Vector3.new(0, -1000, 0)

            p75:SetPrimaryPartCFrame(CFrame.new(v77))
            task.wait(0.5)
        else
            p74:MostrarNotificacao('Ve\u{ed}culo inv\u{e1}lido!')
        end
    end,
    TeleportToPlayer = function(p78, p79, p80)
        if p79 then
            if not p79.PrimaryPart then
                local v81 = p79:FindFirstChild('Body', true) or p79:FindFirstChild('Chassis', true)

                if not (v81 and v81:IsA('BasePart')) then
                    p78:MostrarNotificacao('Parte principal do ve\u{ed}culo n\u{e3}o encontrada!')

                    return
                end

                p79.PrimaryPart = v81
            end

            local v82 = p80 + Vector3.new(5, 0, 5)

            p79:SetPrimaryPartCFrame(CFrame.new(v82))
            task.wait(0.5)
        else
            p78:MostrarNotificacao('Ve\u{ed}culo inv\u{e1}lido!')
        end
    end,
    ExitCarAndReturn = function(p83, p84)
        if p83.LocalPlayer.Character and p83.LocalPlayer.Character:FindFirstChild('Humanoid') then
            local _Humanoid3 = p83.LocalPlayer.Character.Humanoid

            if _Humanoid3.SeatPart then
                _Humanoid3.Sit = false
            end

            task.wait(0.1)

            if p84 then
                p83.LocalPlayer.Character:PivotTo(CFrame.new(p84))
            end
        end
    end,
    AtualizarListaCarros = function(p86)
        local _Vehicles2 = p86.Workspace:FindFirstChild('Vehicles')
        local v88 = {}

        if _Vehicles2 then
            local v89, v90, v91 = ipairs(_Vehicles2:GetChildren())

            while true do
                local v92

                v91, v92 = v89(v90, v91)

                if v91 == nil then
                    break
                end
                if v92.Name:match('Car$') then
                    table.insert(v88, v92.Name)
                end
            end
        end

        return v88
    end,
}

v37:AddSection({
    'Puxar ou Teleportar at\u{e9} os carros dos jogadores',
})

local u94 = nil
local _AddDropdown = v37.AddDropdown
local v96 = {
    Name = 'Lista de Carros',
}
local v97 = u93

v96.Options = u93.AtualizarListaCarros(v97)
v96.Default = ''
v96.Flag = 'player_car_list'

function v96.Callback(p98)
    u94 = p98
    _G.SelectedVehicle = p98
end

local u99 = _AddDropdown(v37, v96)

local function v100()
    u99:Set((u93:AtualizarListaCarros()))
end

v100()
v37:AddButton({
    'Atualizar lista',
    v100,
})
v37:AddButton({
    'Teleportar at\u{e9} o carro',
    function()
        if u94 and u94 ~= '' then
            local v101 = _Vehicles:FindFirstChild(u94)

            if v101 and v101.PrimaryPart then
                u12:PivotTo(v101.PrimaryPart.CFrame * CFrame.new(0, 0, 5))
                u93:MostrarNotificacao('Voc\u{ea} foi teleportado at\u{e9} o carro: ' .. u94)
            else
                u93:MostrarNotificacao('Carro n\u{e3}o encontrado ou sem PrimaryPart!')
            end
        else
            u93:MostrarNotificacao('Nenhum carro selecionado!')
        end
    end,
})
v37:AddParagraph({
    Title = 'Use o Void Protection',
    Content = '',
})
v37:AddToggle({
    Name = 'Matar todos os carros do servidor',
    Description = 'Teleporta os carros para o void',
    Default = false,
    Callback = function(p102)
        local u103 = p102

        if p102 then
            if not (u93.LocalPlayer.Character and u93.LocalPlayer.Character:FindFirstChild('HumanoidRootPart')) then
                u93:MostrarNotificacao('Personagem n\u{e3}o encontrado!')

                return
            end

            local _Position = u93.LocalPlayer.Character.HumanoidRootPart.Position

            u93:ToggleFallDamage(true)
            spawn(function()
                local _Vehicles3 = u93.Workspace:FindFirstChild('Vehicles')

                if _Vehicles3 then
                    local v106, v107, v108 = ipairs(_Vehicles3:GetChildren())
                    local v109 = {}

                    while true do
                        local v110

                        v108, v110 = v106(v107, v108)

                        if v108 == nil then
                            break
                        end
                        if v110.Name:match('Car$') then
                            table.insert(v109, v110)
                        end
                    end

                    local v111, v112, v113 = ipairs(v109)

                    while true do
                        local v114

                        v113, v114 = v111(v112, v113)

                        if v113 == nil or not u103 then
                            break
                        end

                        local _VehicleSeat = v114:FindFirstChildWhichIsA('VehicleSeat', true)

                        if _VehicleSeat and _VehicleSeat.Occupant == nil and u93:TeleportToSeat(_VehicleSeat, v114) then
                            u93:TeleportToVoid(v114)
                            u93:ExitCarAndReturn(_Position)
                            u93:MostrarNotificacao('Carro ' .. v114.Name .. ' foi teleportado para o void!')
                            task.wait(1)
                        end
                    end

                    if u103 then
                        u103 = false

                        u93:ToggleFallDamage(false)
                    end
                else
                    u93:MostrarNotificacao('Pasta de ve\u{ed}culos n\u{e3}o encontrada!')
                end
            end)
        else
            u93:ToggleFallDamage(false)
        end
    end,
})
v37:AddToggle({
    Name = 'Ver C\u{e2}mera do Carro Selecionado',
    Description = 'Foca a c\u{e2}mera no carro selecionado',
    Default = false,
    Callback = function(p116)
        if p116 then
            if not _G.SelectedVehicle or _G.SelectedVehicle == '' then
                u93:MostrarNotificacao('Nenhum carro selecionado!')

                return
            end

            local _Vehicles4 = u93.Workspace:FindFirstChild('Vehicles')

            if not _Vehicles4 then
                u93:MostrarNotificacao('Pasta de ve\u{ed}culos n\u{e3}o encontrada!')

                return
            end

            local v118 = _Vehicles4:FindFirstChild(_G.SelectedVehicle)

            if not v118 then
                u93:MostrarNotificacao('Carro selecionado n\u{e3}o encontrado!')

                return
            end

            local _VehicleSeat2 = v118:FindFirstChildWhichIsA('VehicleSeat', true)

            if not _VehicleSeat2 then
                u93:MostrarNotificacao('Assento do carro n\u{e3}o encontrado!')

                return
            end

            u93.OriginalCameraSubject = u93.Camera.CameraSubject
            u93.OriginalCameraType = u93.Camera.CameraType
            u93.Camera.CameraSubject = _VehicleSeat2
            u93.Camera.CameraType = Enum.CameraType.Follow

            u93:MostrarNotificacao('C\u{e2}mera ajustada para o carro ' .. _G.SelectedVehicle .. '!')
        elseif u93.OriginalCameraSubject then
            u93.Camera.CameraSubject = u93.OriginalCameraSubject
            u93.Camera.CameraType = u93.OriginalCameraType or Enum.CameraType.Custom

            u93:MostrarNotificacao('C\u{e2}mera restaurada ao normal!')

            u93.OriginalCameraSubject = nil
            u93.OriginalCameraType = nil
        end
    end,
})
v37:AddButton({
    Name = 'Destruir Carro Selecionado',
    Description = 'Teleporta o carro selecionado para o void',
    Callback = function()
        if _G.SelectedVehicle and _G.SelectedVehicle ~= '' then
            local _Vehicles5 = u93.Workspace:FindFirstChild('Vehicles')

            if _Vehicles5 then
                local v121 = _Vehicles5:FindFirstChild(_G.SelectedVehicle)

                if v121 then
                    local _VehicleSeat3 = v121:FindFirstChildWhichIsA('VehicleSeat', true)

                    if _VehicleSeat3 then
                        if _VehicleSeat3.Occupant then
                            u93:MostrarNotificacao('O kill car n\u{e3}o foi poss\u{ed}vel, h\u{e1} algu\u{e9}m sentado no assento do motorista!')

                            return
                        elseif u93.LocalPlayer.Character and u93.LocalPlayer.Character:FindFirstChild('HumanoidRootPart') then
                            local _Position2 = u93.LocalPlayer.Character.HumanoidRootPart.Position

                            u93:ToggleFallDamage(true)

                            if u93:TeleportToSeat(_VehicleSeat3, v121) then
                                u93:TeleportToVoid(v121)
                                u93:MostrarNotificacao('Carro ' .. _G.SelectedVehicle .. ' foi teleportado para o void!')
                                u93:ExitCarAndReturn(_Position2)
                            else
                                u93:MostrarNotificacao('Falha ao sentar no carro!')
                            end

                            u93:ToggleFallDamage(false)
                        else
                            u93:MostrarNotificacao('Personagem do jogador n\u{e3}o encontrado!')
                        end
                    else
                        u93:MostrarNotificacao('Assento do carro n\u{e3}o encontrado!')

                        return
                    end
                else
                    u93:MostrarNotificacao('Carro selecionado n\u{e3}o encontrado!')

                    return
                end
            else
                u93:MostrarNotificacao('Pasta de ve\u{ed}culos n\u{e3}o encontrada!')

                return
            end
        else
            u93:MostrarNotificacao('Nenhum carro selecionado!')

            return
        end
    end,
})
v37:AddButton({
    Name = 'Trazer Carro Selecionado',
    Description = 'Teleporta o carro selecionado para sua posi\u{e7}\u{e3}o',
    Callback = function()
        if _G.SelectedVehicle and _G.SelectedVehicle ~= '' then
            local _Vehicles6 = u93.Workspace:FindFirstChild('Vehicles')

            if _Vehicles6 then
                local v125 = _Vehicles6:FindFirstChild(_G.SelectedVehicle)

                if v125 then
                    local _VehicleSeat4 = v125:FindFirstChildWhichIsA('VehicleSeat', true)

                    if _VehicleSeat4 then
                        if _VehicleSeat4.Occupant then
                            u93:MostrarNotificacao('O teleporte do carro n\u{e3}o foi poss\u{ed}vel, h\u{e1} algu\u{e9}m sentado no assento do motorista!')

                            return
                        elseif u93.LocalPlayer.Character and u93.LocalPlayer.Character:FindFirstChild('HumanoidRootPart') then
                            local _Position3 = u93.LocalPlayer.Character.HumanoidRootPart.Position

                            u93:ToggleFallDamage(true)

                            if u93:TeleportToSeat(_VehicleSeat4, v125) then
                                u93:TeleportToPlayer(v125, _Position3)
                                u93:MostrarNotificacao('Carro ' .. _G.SelectedVehicle .. ' foi teleportado para voc\u{ea}!')
                                u93:ExitCarAndReturn(_Position3)
                            else
                                u93:MostrarNotificacao('Falha ao sentar no carro!')
                            end

                            u93:ToggleFallDamage(false)
                        else
                            u93:MostrarNotificacao('Personagem do jogador n\u{e3}o encontrado!')
                        end
                    else
                        u93:MostrarNotificacao('Assento do carro n\u{e3}o encontrado!')

                        return
                    end
                else
                    u93:MostrarNotificacao('Carro selecionado n\u{e3}o encontrado!')

                    return
                end
            else
                u93:MostrarNotificacao('Pasta de ve\u{ed}culos n\u{e3}o encontrada!')

                return
            end
        else
            u93:MostrarNotificacao('Nenhum carro selecionado!')

            return
        end
    end,
})
v37:AddButton({
    Name = 'Trazer Todos os Carros',
    Description = 'Teleporta todos os carros do servidor para sua posi\u{e7}\u{e3}o',
    Callback = function()
        if u93.LocalPlayer.Character and u93.LocalPlayer.Character:FindFirstChild('HumanoidRootPart') then
            local _Position4 = u93.LocalPlayer.Character.HumanoidRootPart.Position
            local _Vehicles7 = u93.Workspace:FindFirstChild('Vehicles')

            if _Vehicles7 then
                u93:ToggleFallDamage(true)

                local v130, v131, v132 = ipairs(_Vehicles7:GetChildren())
                local v133 = {}

                while true do
                    local v134

                    v132, v134 = v130(v131, v132)

                    if v132 == nil then
                        break
                    end
                    if v134.Name:match('Car$') then
                        table.insert(v133, v134)
                    end
                end

                local v135, v136, v137 = ipairs(v133)

                while true do
                    local v138

                    v137, v138 = v135(v136, v137)

                    if v137 == nil then
                        break
                    end

                    local _VehicleSeat5 = v138:FindFirstChildWhichIsA('VehicleSeat', true)

                    if _VehicleSeat5 and _VehicleSeat5.Occupant == nil then
                        if u93:TeleportToSeat(_VehicleSeat5, v138) then
                            u93:TeleportToPlayer(v138, _Position4)
                            u93:ExitCarAndReturn(_Position4)
                            u93:MostrarNotificacao('Carro ' .. v138.Name .. ' foi teleportado para voc\u{ea}!')
                            task.wait(1)
                        else
                            u93:MostrarNotificacao('Falha ao sentar no carro ' .. v138.Name .. '!')
                        end
                    elseif _VehicleSeat5 then
                        u93:MostrarNotificacao('Carro ' .. v138.Name .. ' ignorado: algu\u{e9}m est\u{e1} no assento do motorista!')
                    else
                        u93:MostrarNotificacao('Carro ' .. v138.Name .. ' ignorado: assento n\u{e3}o encontrado!')
                    end
                end

                u93:ToggleFallDamage(false)

                if #v133 == 0 then
                    u93:MostrarNotificacao('Nenhum carro dispon\u{ed}vel para teleportar!')
                end
            else
                u93:MostrarNotificacao('Pasta de ve\u{ed}culos n\u{e3}o encontrada!')
            end
        else
            u93:MostrarNotificacao('Personagem do jogador n\u{e3}o encontrado!')

            return
        end
    end,
})
u93.Workspace:WaitForChild('Vehicles').ChildAdded:Connect(function()
    u99:Set(u93:AtualizarListaCarros())
end)
u93.Workspace:WaitForChild('Vehicles').ChildRemoved:Connect(function()
    u99:Set(u93:AtualizarListaCarros())
end)

local u140 = false

u93.LocalPlayer.CharacterAdded:Connect(function(p141)
    local _Humanoid4 = p141:WaitForChild('Humanoid')

    if u140 then
        _Humanoid4:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
        _Humanoid4:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)
        _Humanoid4:SetStateEnabled(Enum.HumanoidStateType.GettingUp, true)

        _Humanoid4.PlatformStand = false
    else
        _Humanoid4:SetStateEnabled(Enum.HumanoidStateType.FallingDown, true)
        _Humanoid4:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, true)
    end
end)

local _LocalPlayer3 = game:GetService('Players').LocalPlayer

v37:AddTextBox({
    Title = 'Velocity',
    Default = '100',
    PlaceholderText = '100',
    ClearText = false,
    Callback = function(p144)
        local v145 = _Workspace2.Vehicles:FindFirstChild(_LocalPlayer3.Name .. 'Car')

        if v145 then
            local v146, v147, v148 = pairs(v145:GetDescendants())

            while true do
                local v149

                v148, v149 = v146(v147, v148)

                if v148 == nil then
                    break
                end
                if v149:IsA('VehicleSeat') and v149:FindFirstChild('TopSpeed') then
                    v149.TopSpeed.Value = tonumber(p144) or 100
                end
            end
        end
    end,
})
v37:AddTextBox({
    Title = 'Turbo',
    Default = '12',
    PlaceholderText = '12',
    ClearText = false,
    Callback = function(p150)
        local v151 = _Workspace2.Vehicles:FindFirstChild(_LocalPlayer3.Name .. 'Car')

        if v151 then
            local v152, v153, v154 = pairs(v151:GetDescendants())

            while true do
                local v155

                v154, v155 = v152(v153, v154)

                if v154 == nil then
                    break
                end
                if v155:IsA('VehicleSeat') and v155:FindFirstChild('Turbo') then
                    v155.Turbo.Value = tonumber(p150) or 12
                end
            end
        end
    end,
})
v38:AddSection({
    'Trolls com jogadores',
})

local u156 = nil
local u158 = v38:AddDropdown({
    Name = 'Lista de Jogadores',
    Options = {},
    Default = '',
    Callback = function(p157)
        u156 = p157
    end,
})

local function v165()
    local v159 = _Players
    local v160, v161, v162 = ipairs(v159:GetPlayers())
    local v163 = {}

    while true do
        local v164

        v162, v164 = v160(v161, v162)

        if v162 == nil then
            break
        end
        if v164 ~= _LocalPlayer then
            table.insert(v163, v164.Name)
        end
    end

    u158:Set(v163)
end

v165()
v38:AddButton({
    'Atualizar lista',
    v165,
})
v38:AddButton({
    'Teleportar at\u{e9} jogador',
    function()
        if u156 then
            local v166 = _Players:FindFirstChild(u156)

            if v166 and v166.Character then
                u12:PivotTo(v166.Character:GetPivot())
            else
                warn('Jogador inv\u{e1}lido ou sem personagem.')
            end
        else
            warn('Nenhum jogador selecionado.')
        end
    end,
})
v38:AddToggle({
    Name = 'Assistir jogador (Spectate)',
    Flag = 'SpectarJogador',
    Callback = function(p167)
        if u156 then
            u2:spectatePlayer({p167, u156})
        else
            warn('Nenhum jogador selecionado.')
        end
    end,
})

local u168 = false
local u169 = nil

v38:AddSection({
    'Bot\u{f5}es MUITO roubados e abuser',
})

local function u206(p170)
    if p170 and (p170.Character and _LocalPlayer.Character) then
        local u171 = _LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()
        local _Humanoid5 = u171:FindFirstChildOfClass('Humanoid')
        local _HumanoidRootPart3 = u171:FindFirstChild('HumanoidRootPart')

        if _Humanoid5 and _HumanoidRootPart3 then
            local _Position5 = _HumanoidRootPart3.Position

            pcall(function()
                _HumanoidRootPart3.Anchored = true
                _HumanoidRootPart3.CFrame = CFrame.new(Vector3.new(1181.83, 76.08, -1158.83))

                task.wait(0.2)

                _HumanoidRootPart3.Velocity = Vector3.zero
                _HumanoidRootPart3.RotVelocity = Vector3.zero
                _HumanoidRootPart3.Anchored = false

                if _Humanoid5 then
                    _Humanoid5:ChangeState(Enum.HumanoidStateType.GettingUp)
                end
            end)
            task.wait(0.5)

            local u175 = {
                'DeleteAllVehicles',
            }

            pcall(function()
                _ReplicatedStorage:WaitForChild('RE'):WaitForChild('1Ca1r'):FireServer(unpack(u175))
            end)

            u175 = {
                'PickingCar',
                'SchoolBus',
            }

            pcall(function()
                _ReplicatedStorage:WaitForChild('RE'):WaitForChild('1Ca1r'):FireServer(unpack(u175))
            end)
            task.wait(1)

            local _Vehicles8 = _Workspace2:FindFirstChild('Vehicles')

            if _Vehicles8 then
                local u177 = _Vehicles8:FindFirstChild(_LocalPlayer.Name .. 'Car')

                if u177 then
                    pcall(function()
                        _HumanoidRootPart3.Anchored = true
                        _HumanoidRootPart3.CFrame = CFrame.new(Vector3.new(1171.15, 79.45, -1166.2))

                        task.wait(0.2)

                        _HumanoidRootPart3.Velocity = Vector3.zero
                        _HumanoidRootPart3.RotVelocity = Vector3.zero
                        _HumanoidRootPart3.Anchored = false

                        _Humanoid5:ChangeState(Enum.HumanoidStateType.Seated)
                    end)

                    local v178 = tick()

                    while true do
                        task.wait()

                        if tick() - v178 > 10 then
                            break
                        end
                        if _Humanoid5.Sit then
                            local v179, v180, v181 = ipairs(u177:GetDescendants())

                            while true do
                                local u182

                                v181, u182 = v179(v180, v181)

                                if v181 == nil then
                                    break
                                end
                                if u182:IsA('BasePart') then
                                    u182.CanCollide = false

                                    pcall(function()
                                        u182:SetNetworkOwner(nil)
                                    end)
                                end
                            end

                            running = true
                            connection = _RunService.Stepped:Connect(function()
                                if running then
                                    local v183 = u171
                                    local v184, v185, v186 = ipairs(v183:GetDescendants())

                                    while true do
                                        local v187

                                        v186, v187 = v184(v185, v186)

                                        if v186 == nil then
                                            break
                                        end
                                        if v187:IsA('BasePart') then
                                            v187.CanCollide = false
                                        end
                                    end
                                end
                            end)

                            local u188 = tick()
                            local u189 = nil

                            flingConnection = _RunService.Heartbeat:Connect(function()
                                if not running then
                                    return
                                end
                                if not (p170 and p170.Character) then
                                    running = false

                                    return
                                end

                                local _HumanoidRootPart4 = p170.Character:FindFirstChild('HumanoidRootPart')
                                local _Humanoid6 = p170.Character:FindFirstChild('Humanoid')

                                if not (_HumanoidRootPart4 and _Humanoid6) then
                                    running = false

                                    return
                                end
                                if not (_HumanoidRootPart3 and _Humanoid5) then
                                    running = false

                                    return
                                end

                                local u192 = Vector3.new(math.random(-10, 10), 0, math.random(-10, 10))

                                pcall(function()
                                    local v193 = _HumanoidRootPart4.Position + u192

                                    u177:PivotTo(CFrame.new(v193) * CFrame.Angles(math.rad(_Workspace2.DistributedGameTime * 12000), math.rad(_Workspace2.DistributedGameTime * 15000), math.rad(_Workspace2.DistributedGameTime * 18000)))
                                end)

                                local v194 = u177
                                local v195, v196, v197 = ipairs(v194:GetDescendants())
                                local v198 = false

                                while true do
                                    local v199

                                    v197, v199 = v195(v196, v197)

                                    if v197 == nil then
                                        break
                                    end
                                    if (v199:IsA('Seat') or v199:IsA('VehicleSeat')) and (v199.Name ~= 'VehicleSeat' and v199.Occupant == _Humanoid6) then
                                        v198 = true

                                        break
                                    end
                                end

                                if v198 or tick() - u188 > 10 then
                                    running = false

                                    flingConnection:Disconnect()

                                    flingConnection = nil

                                    pcall(function()
                                        u177:PivotTo(CFrame.new(Vector3.new(-59599.73, 2040070.5, -293391.16)))
                                    end)

                                    u189 = Instance.new('BodyVelocity')
                                    u189.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
                                    u189.Velocity = Vector3.new(math.random(-5, 5), 5, math.random(-5, 5)).Unit * 1000000 + Vector3.new(0, 1000000, 0)
                                    u189.Parent = _HumanoidRootPart3

                                    task.wait(0.5)

                                    local u200 = {
                                        'DeleteAllVehicles',
                                    }

                                    pcall(function()
                                        _ReplicatedStorage:WaitForChild('RE'):WaitForChild('1Ca1r'):FireServer(unpack(u200))
                                    end)

                                    if u189 then
                                        u189:Destroy()

                                        local v201 = u171
                                        local v202, v203, v204 = ipairs(v201:GetDescendants())

                                        while true do
                                            local v205

                                            v204, v205 = v202(v203, v204)

                                            if v204 == nil then
                                                break
                                            end
                                            if v205:IsA('BasePart') then
                                                v205.CanCollide = true
                                            end
                                        end
                                    end

                                    pcall(function()
                                        _HumanoidRootPart3.Anchored = true
                                        _HumanoidRootPart3.CFrame = CFrame.new(_Position5 + Vector3.new(0, 5, 0))

                                        task.wait(0.2)

                                        _HumanoidRootPart3.Velocity = Vector3.zero
                                        _HumanoidRootPart3.RotVelocity = Vector3.zero
                                        _HumanoidRootPart3.Anchored = false

                                        if _Humanoid5 then
                                            _Humanoid5:ChangeState(Enum.HumanoidStateType.GettingUp)
                                        end
                                    end)

                                    if flingToggle then
                                        flingToggle:Set(false)
                                    end
                                end
                            end)

                            return
                        end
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
end

v38:AddButton({
    Name = 'Matar Jogador com o Sof\u{e1}',
    Callback = function()
        local u207 = _Players:FindFirstChild(u156)

        if u207 and (u207.Character and u207 ~= _LocalPlayer) then
            local u208 = true
            local _CurrentCamera2 = _Workspace.CurrentCamera
            local _Character = _LocalPlayer.Character

            if _Character then
                _Character = _LocalPlayer.Character:FindFirstChild('HumanoidRootPart')
            end

            local _Character2 = u207.Character

            if _Character2 then
                _Character2 = u207.Character:FindFirstChild('HumanoidRootPart')
            end
            if _Character and _Character2 then
                local _Character3 = _LocalPlayer.Character
                local _Humanoid7 = _Character3:FindFirstChildOfClass('Humanoid')
                local _CFrame = _Character.CFrame

                _ReplicatedStorage:WaitForChild('RE'):WaitForChild('1Clea1rTool1s'):FireServer('ClearAllTools')
                task.wait(0.2)
                _ReplicatedStorage.RE:FindFirstChild('1Too1l'):InvokeServer('PickingTools', 'Couch')
                task.wait(0.3)

                local _Couch = _LocalPlayer.Backpack:FindFirstChild('Couch')

                if _Couch then
                    _Couch.Parent = _Character3
                end

                task.wait(0.1)
                game:GetService('VirtualInputManager'):SendKeyEvent(true, Enum.KeyCode.F, false, game)
                task.wait(0.25)

                _Workspace.FallenPartsDestroyHeight = 0 / 0

                local _BodyVelocity = Instance.new('BodyVelocity')

                _BodyVelocity.Name = 'FlingForce'
                _BodyVelocity.Velocity = Vector3.new(900000000, 900000000, 900000000)
                _BodyVelocity.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
                _BodyVelocity.Parent = _Character

                _Humanoid7:SetStateEnabled(Enum.HumanoidStateType.Seated, false)

                _Humanoid7.PlatformStand = false
                _CurrentCamera2.CameraSubject = u207.Character:FindFirstChild('Head') or (_Character2 or _Humanoid7)

                task.spawn(function()
                    local v217 = {_Character}
                    local v218 = 0

                    while u208 and (u207 and u207.Character) and (u207.Character:FindFirstChildOfClass('Humanoid') and not u207.Character:FindFirstChildOfClass('Humanoid').Sit) do
                        v218 = v218 + 50

                        local v219, v220, v221 = ipairs(v217)

                        while true do
                            local v222

                            v221, v222 = v219(v220, v221)

                            if v221 == nil then
                                break
                            end

                            local _HumanoidRootPart5 = u207.Character.HumanoidRootPart
                            local v224 = _HumanoidRootPart5.Position + _HumanoidRootPart5.Velocity / 1.5

                            _Character.CFrame = CFrame.new(v224) * CFrame.Angles(math.rad(v218), 0, 0)
                        end

                        _Character.Velocity = Vector3.new(900000000, 900000000, 900000000)
                        _Character.RotVelocity = Vector3.new(900000000, 900000000, 900000000)

                        task.wait()
                    end

                    u208 = false

                    _BodyVelocity:Destroy()
                    _Humanoid7:SetStateEnabled(Enum.HumanoidStateType.Seated, true)

                    _Humanoid7.PlatformStand = false
                    _Character.CFrame = _CFrame
                    _CurrentCamera2.CameraSubject = _Humanoid7

                    local v225 = _Character3
                    local v226, v227, v228 = pairs(v225:GetDescendants())

                    while true do
                        local v229

                        v228, v229 = v226(v227, v228)

                        if v228 == nil then
                            break
                        end
                        if v229:IsA('BasePart') then
                            v229.Velocity = Vector3.zero
                            v229.RotVelocity = Vector3.zero
                        end
                    end

                    _Humanoid7:UnequipTools()
                    _ReplicatedStorage.RE:FindFirstChild('1Too1l'):InvokeServer('PickingTools', 'Couch')
                end)
            end
        else
            u1:Notify('Erro', 'Selecione um jogador v\u{e1}lido!', 3)

            return
        end
    end,
})
v38:AddToggle({
    Name = 'Matar todos os jogadores com o sof\u{e1}',
    Flag = 'FlingAllPlayers',
    Callback = function(p230)
        flingAllAtivado = p230

        if flingAllLoop then
            task.cancel(flingAllLoop)
        end
        if p230 then
            flingAllLoop = task.spawn(function()
                local v231 = _Players
                local v232, v233, v234 = ipairs(v231:GetPlayers())

                while true do
                    local v235

                    v234, v235 = v232(v233, v234)

                    if v234 == nil or not flingAllAtivado then
                        break
                    end
                    if v235 ~= _LocalPlayer and v235.Character and v235.Character:FindFirstChild('HumanoidRootPart') then
                        local _Character4 = _LocalPlayer.Character

                        if _Character4 then
                            _Character4 = _LocalPlayer.Character:FindFirstChild('HumanoidRootPart')
                        end

                        local _Character5 = v235.Character

                        if _Character5 then
                            _Character5 = v235.Character:FindFirstChild('HumanoidRootPart')
                        end
                        if _Character4 and _Character5 then
                            _ReplicatedStorage:WaitForChild('RE'):WaitForChild('1Clea1rTool1s'):FireServer('ClearAllTools')
                            task.wait(0.2)
                            _ReplicatedStorage.RE:FindFirstChild('1Too1l'):InvokeServer('PickingTools', 'Couch')
                            task.wait(0.3)

                            local _Couch2 = _LocalPlayer.Backpack:FindFirstChild('Couch')

                            if _Couch2 then
                                _Couch2.Parent = _LocalPlayer.Character
                            end

                            task.wait(0.1)
                            game:GetService('VirtualInputManager'):SendKeyEvent(true, Enum.KeyCode.F, false, game)
                            task.wait(0.25)

                            local _BodyVelocity2 = Instance.new('BodyVelocity')

                            _BodyVelocity2.Name = 'FlingForce'
                            _BodyVelocity2.Velocity = Vector3.new(900000000, 900000000, 900000000)
                            _BodyVelocity2.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
                            _BodyVelocity2.Parent = _Character4

                            local _Humanoid8 = _LocalPlayer.Character:FindFirstChildOfClass('Humanoid')
                            local _CFrame2 = _Character4.CFrame

                            _Humanoid8:SetStateEnabled(Enum.HumanoidStateType.Seated, false)

                            _Humanoid8.PlatformStand = false

                            local v242 = 0

                            while flingAllAtivado and (v235 and v235.Character) and (v235.Character:FindFirstChild('Humanoid') and not v235.Character:FindFirstChild('Humanoid').Sit) do
                                v242 = v242 + 50

                                local v243 = _Character5.Position + _Character5.Velocity / 1.5

                                _Character4.CFrame = CFrame.new(v243) * CFrame.Angles(math.rad(v242), 0, 0)
                                _Character4.Velocity = Vector3.new(900000000, 900000000, 900000000)
                                _Character4.RotVelocity = Vector3.new(900000000, 900000000, 900000000)

                                task.wait()
                            end

                            _BodyVelocity2:Destroy()

                            _Character4.CFrame = _CFrame2

                            _Humanoid8:SetStateEnabled(Enum.HumanoidStateType.Seated, true)

                            _Humanoid8.PlatformStand = false

                            local v244, v245, v246 = pairs(_LocalPlayer.Character:GetDescendants())

                            while true do
                                local v247

                                v246, v247 = v244(v245, v246)

                                if v246 == nil then
                                    break
                                end
                                if v247:IsA('BasePart') then
                                    v247.Velocity = Vector3.zero
                                    v247.RotVelocity = Vector3.zero
                                end
                            end

                            _Humanoid8:UnequipTools()
                            task.wait(0.5)
                        end
                    end
                end
            end)
        end
    end,
})
v38:AddToggle({
    Name = 'Freeze All (Todos)',
    Flag = 'ToggleFreezeAll',
    Callback = function(p248)
        u168 = p248

        if p248 then
            local _Players3 = game:GetService('Players')
            local _ReplicatedStorage2 = game:GetService('ReplicatedStorage')
            local _RunService2 = game:GetService('RunService')
            local _LocalPlayer4 = _Players3.LocalPlayer
            local __1Gu1n = _ReplicatedStorage2.RE:FindFirstChild('1Gu1n')
            local u254 = 1

            u169 = _RunService2.Stepped:Connect(function()
                local v255 = _Players3:GetPlayers()

                if #v255 >= 2 then
                    u254 = u254 + 1

                    if u254 > #v255 then
                        u254 = 1
                    end

                    local v256 = v255[u254]

                    if v256 == _LocalPlayer4 then
                        u254 = u254 + 1

                        if u254 > #v255 then
                            u254 = 1
                        end

                        v256 = v255[u254]
                    end
                    if v256 and v256.Character and v256.Character:FindFirstChild('HumanoidRootPart') then
                        local v257 = Vector3.new(math.random(100000000000000, 1000000000000000), math.random(100000000000000, 1000000000000000), math.random(100000000000000, 1000000000000000))
                        local v258 = {
                            v256.Character.HumanoidRootPart,
                            v256.Character.HumanoidRootPart,
                            v257,
                            v256.Character.HumanoidRootPart.Position,
                        }
                        local _Assault = _LocalPlayer4.Backpack:FindFirstChild('Assault')

                        if _Assault then
                            _Assault = _LocalPlayer4.Backpack.Assault.GunScript_Local:FindFirstChild('MuzzleEffect')
                        end

                        v258[5] = _Assault

                        local _Assault2 = _LocalPlayer4.Backpack:FindFirstChild('Assault')

                        if _Assault2 then
                            _Assault2 = _LocalPlayer4.Backpack.Assault.GunScript_Local:FindFirstChild('HitEffect')
                        end

                        v258[6] = _Assault2
                        v258[7] = 0
                        v258[8] = 0
                        v258[9] = {false}
                        v258[10] = {
                            25,
                            Vector3.new(100, 100, 100),
                            BrickColor.new(29),
                            0.25,
                            Enum.Material.SmoothPlastic,
                            0.25,
                        }
                        v258[11] = true
                        v258[12] = false

                        __1Gu1n:FireServer(unpack(v258))
                    end
                end
            end)
        elseif u169 then
            u169:Disconnect()

            u169 = nil
        end
    end,
})

local u261 = nil

local function u262()
    if not _LocalPlayer.Backpack:FindFirstChild('Assault') then
        pcall(function()
            _ReplicatedStorage.RE:FindFirstChild('1Too1l'):InvokeServer('PickingTools', 'Assault')
        end)
        task.wait(0.5)
    end
end
local function u269()
    annoyLoop = true
    u261 = _RunService.Heartbeat:Connect(function()
        if annoyLoop then
            u262()

            local v263 = not _LocalPlayer.Backpack:FindFirstChild('Assault') and _LocalPlayer.Character

            if v263 then
                v263 = _LocalPlayer.Character:FindFirstChild('Assault')
            end
            if v263 then
                local _GunScript_Local = v263:FindFirstChild('GunScript_Local')

                if _GunScript_Local then
                    local v265

                    if u156 and (_Players:FindFirstChild(u156) and _Players[u156].Character and _Players[u156].Character:FindFirstChild('HumanoidRootPart')) then
                        v265 = _Players[u156].Character.HumanoidRootPart
                    else
                        if not (_LocalPlayer.Character and _LocalPlayer.Character:FindFirstChild('HumanoidRootPart')) then
                            return
                        end

                        v265 = _LocalPlayer.Character.HumanoidRootPart
                    end

                    local v266 = v265.Position + Vector3.new(math.random(-10, 10), math.random(5, 15), math.random(-10, 10))
                    local _RE3 = _ReplicatedStorage:FindFirstChild('RE')

                    if _RE3 then
                        _RE3 = _RE3:FindFirstChild('1Gu1n')
                    end
                    if _RE3 then
                        for _ = 1, 20 do
                            local v268 = {
                                v265,
                                v265,
                                Vector3.new(math.random(-999000000, 999000000), math.random(200000000, 300000000), math.random(-999000000, 999000000)),
                                v266,
                                _GunScript_Local:FindFirstChild('MuzzleEffect'),
                                _GunScript_Local:FindFirstChild('HitEffect'),
                                0,
                                0,
                                {false},
                                {
                                    9999,
                                    Vector3.new(9999, 9999, 9999),
                                    BrickColor.new('Really red'),
                                    0.05,
                                    Enum.Material.Neon,
                                    0.05,
                                },
                                true,
                                false,
                            }

                            _RE3:FireServer(unpack(v268))
                        end
                    end
                    if u156 and (_Players:FindFirstChild(u156) and _Players[u156].Character and _Players[u156].Character:FindFirstChild('Humanoid')) then
                        Camera.CameraSubject = _Players[u156].Character.Humanoid
                    elseif _LocalPlayer.Character and _LocalPlayer.Character:FindFirstChild('Humanoid') then
                        Camera.CameraSubject = _LocalPlayer.Character.Humanoid
                    end

                    Camera.CameraType = Enum.CameraType.Custom
                end
            else
                return
            end
        else
            return
        end
    end)
end
local function u270()
    annoyLoop = false

    if u261 then
        u261:Disconnect()

        u261 = nil
    end
    if _LocalPlayer.Character and _LocalPlayer.Character:FindFirstChild('Humanoid') then
        Camera.CameraSubject = _LocalPlayer.Character.Humanoid
        Camera.CameraType = Enum.CameraType.Custom
    end
end

v38:AddToggle({
    Name = 'Annoy (visualiza jogador)',
    Description = 'Ataca o jogador selecionado e visualiza ele. Desligue para parar de visualizar.',
    Default = false,
    Callback = function(p271)
        if p271 then
            u269()
        else
            u270()
        end
    end,
})
v38:AddButton({
    Name = 'Fling Bus',
    Callback = function()
        if u156 then
            local v272 = _Players:FindFirstChild(u156)

            if v272 and v272.Character then
                u206(v272)
                u1:Notify('Sucesso', 'Fling Bus iniciado para ' .. u156, 3)
            else
                u1:Notify('Erro', 'Jogador inv\u{e1}lido ou sem personagem!', 3)
            end
        else
            u1:Notify('Erro', 'Selecione um jogador v\u{e1}lido!', 3)
        end
    end,
})

local u273 = false
local u274 = false

local function u276()
    local _Backpack = _LocalPlayer:FindFirstChild('Backpack')

    if _Backpack then
        _Backpack = _Backpack:FindFirstChild('Assault')
    end
    if not _Backpack then
        pcall(function()
            _ReplicatedStorage.RE:FindFirstChild('1Too1l'):InvokeServer('PickingTools', 'Assault')
        end)
        task.wait(0.5)

        _Backpack = _LocalPlayer:FindFirstChild('Backpack')

        if _Backpack then
            _Backpack = _Backpack:FindFirstChild('Assault')
        end
    end

    return _Backpack
end
local function u283(p277)
    if p277 and p277.Character then
        local _HumanoidRootPart6 = p277.Character:FindFirstChild('HumanoidRootPart')

        if _HumanoidRootPart6 then
            local v279 = u276()

            if v279 then
                v279 = v279:FindFirstChild('GunScript_Local')
            end

            local v280

            if v279 then
                v280 = v279:FindFirstChild('MuzzleEffect')
            else
                v280 = v279
            end
            if v279 then
                v279 = v279:FindFirstChild('HitEffect')
            end
            if _HumanoidRootPart6 and (v280 and v279) then
                local u281 = {
                    _HumanoidRootPart6,
                    _HumanoidRootPart6,
                    Vector3.new(100000000376832, 100000000376832, 100000000376832),
                    _HumanoidRootPart6.Position,
                    v280,
                    v279,
                    0,
                    0,
                    {false},
                    {
                        25,
                        Vector3.new(100, 100, 100),
                        BrickColor.new(29),
                        0.25,
                        Enum.Material.SmoothPlastic,
                        0.25,
                    },
                    true,
                    false,
                }

                pcall(function()
                    local _RE4 = _ReplicatedStorage:FindFirstChild('RE')

                    if _RE4 then
                        _RE4 = _ReplicatedStorage.RE:FindFirstChild('1Gu1n')
                    end
                    if _RE4 then
                        _RE4:FireServer(unpack(u281))
                    end
                end)
            end
        end
    else
        return
    end
end

task.spawn(function()
    while task.wait(0.1) do
        if u273 then
            local v284 = _Players
            local v285, v286, v287 = ipairs(v284:GetPlayers())

            while true do
                local v288

                v287, v288 = v285(v286, v287)

                if v287 == nil then
                    break
                end
                if v288 ~= _LocalPlayer then
                    u283(v288)
                    task.wait(0.05)
                end
            end
        elseif u274 and u156 then
            local v289 = _Players:FindFirstChild(u156)

            if v289 then
                u283(v289)
            end

            task.wait(0.05)
        end
    end
end)
v38:AddToggle({
    Name = 'Crash Jogador Selecionado',
    Flag = 'CrashIndividualToggle',
    Callback = function(p290)
        u274 = p290
    end,
})
v38:AddToggle({
    Name = 'Crash All',
    Flag = 'CrashAllToggle',
    Callback = function(p291)
        u273 = p291
    end,
})

local u292 = false
local u293 = false

v38:AddToggle({
    Name = 'Ativar Skybox FE',
    Description = 'Para trocar a Skybox, basta mudar a sua camisa no Roblox.',
    Flag = 'ToggleSkyboxFE',
    Callback = function(p294)
        local _ReplicatedStorage3 = game:GetService('ReplicatedStorage')
        local _LocalPlayer5 = game:GetService('Players').LocalPlayer

        if u292 then
            if p294 then
                u293 = true

                local u297 = {
                    {100839513065432},
                }

                pcall(function()
                    _ReplicatedStorage3:WaitForChild('Remotes'):WaitForChild('ChangeCharacterBody'):InvokeServer(unpack(u297))
                end)
                task.wait(0.5)

                local _Humanoid9 = (_LocalPlayer5.Character or _LocalPlayer5.CharacterAdded:Wait()):FindFirstChildOfClass('Humanoid')

                if _Humanoid9 then
                    (function(p299)
                        local _Animation = Instance.new('Animation')

                        _Animation.AnimationId = 'rbxassetid://' .. p299

                        local v301 = _Humanoid9:LoadAnimation(_Animation)

                        v301.Priority = Enum.AnimationPriority.Action4

                        v301:Play(0.1, 1, 1)

                        return v301
                    end)(101852027997337)
                    task.wait(0.5)

                    local _Animation2 = Instance.new('Animation')

                    _Animation2.AnimationId = 'rbxassetid://3695333486'

                    local v303 = _Humanoid9:LoadAnimation(_Animation2)

                    v303.Priority = Enum.AnimationPriority.Movement

                    v303:Play(0.1, 1, 0)
                end

                u1:Notify('Skybox FE', 'Ativado com sucesso!')
            else
                if not u293 then
                    u1:Notify('Skybox FE', 'Ignorado: n\u{e3}o foi ativado por voc\u{ea}.')

                    return
                end

                pcall(function()
                    _ReplicatedStorage3.Remotes.ResetCharacterAppearance:FireServer()
                end)
                task.wait(0.3)

                local _Character6 = _LocalPlayer5.Character
                local v305 = _Character6 and _Character6:FindFirstChildOfClass('Humanoid')

                if v305 then
                    v305.Health = 0
                end

                u1:Notify('Skybox FE', 'Desativado e apar\u{ea}ncia restaurada!')

                u293 = false
            end
        else
            u292 = true

            if p294 then
                u293 = true
            end
        end
    end,
})
v36:AddSection({
    'Copiar avatar dos jogadores',
})

local _Remotes = _ReplicatedStorage:WaitForChild('Remotes')

local function u313()
    local v307 = _Players
    local v308, v309, v310 = ipairs(v307:GetPlayers())
    local v311 = {}

    while true do
        local v312

        v310, v312 = v308(v309, v310)

        if v310 == nil then
            break
        end
        if v312.Name ~= _LocalPlayer.Name then
            table.insert(v311, v312.Name)
        end
    end

    return v311
end

local u314 = nil
local u316 = v36:AddDropdown({
    Name = 'Lista de Jogadores',
    Description = '',
    Options = u313(),
    Default = '',
    Flag = 'player_list',
    Callback = function(p315)
        u314 = p315
    end,
})

local function u317()
    u316:Set(u313())
end

u317()
v36:AddButton({
    'Atualizar lista',
    function()
        u317()
    end,
})
_Players.PlayerAdded:Connect(u317)
_Players.PlayerRemoving:Connect(u317)
v36:AddButton({
    Name = 'Copiar Avatar',
    Callback = function()
        if u314 then
            local _Character7 = _Players.LocalPlayer.Character
            local v319 = _Players:FindFirstChild(u314)

            if v319 and v319.Character then
                if _Character7 then
                    _Character7 = _Character7:FindFirstChildOfClass('Humanoid')
                end

                local _Humanoid10 = v319.Character:FindFirstChildOfClass('Humanoid')

                if _Character7 and _Humanoid10 then
                    local v321 = _Character7:GetAppliedDescription()
                    local v322, v323, v324 = ipairs(v321:GetAccessories(true))

                    while true do
                        local v325

                        v324, v325 = v322(v323, v324)

                        if v324 == nil then
                            break
                        end
                        if v325.AssetId and tonumber(v325.AssetId) then
                            _Remotes.Wear:InvokeServer(tonumber(v325.AssetId))
                            task.wait(0.2)
                        end
                    end

                    if tonumber(v321.Shirt) then
                        _Remotes.Wear:InvokeServer(tonumber(v321.Shirt))
                        task.wait(0.2)
                    end
                    if tonumber(v321.Pants) then
                        _Remotes.Wear:InvokeServer(tonumber(v321.Pants))
                        task.wait(0.2)
                    end
                    if tonumber(v321.Face) then
                        _Remotes.Wear:InvokeServer(tonumber(v321.Face))
                        task.wait(0.2)
                    end

                    local v326 = _Humanoid10:GetAppliedDescription()
                    local v327 = {
                        {
                            v326.Torso,
                            v326.RightArm,
                            v326.LeftArm,
                            v326.RightLeg,
                            v326.LeftLeg,
                            v326.Head,
                        },
                    }

                    _Remotes.ChangeCharacterBody:InvokeServer(unpack(v327))
                    task.wait(0.5)

                    if tonumber(v326.Shirt) then
                        _Remotes.Wear:InvokeServer(tonumber(v326.Shirt))
                        task.wait(0.3)
                    end
                    if tonumber(v326.Pants) then
                        _Remotes.Wear:InvokeServer(tonumber(v326.Pants))
                        task.wait(0.3)
                    end
                    if tonumber(v326.Face) then
                        _Remotes.Wear:InvokeServer(tonumber(v326.Face))
                        task.wait(0.3)
                    end

                    local v328, v329, v330 = ipairs(v326:GetAccessories(true))

                    while true do
                        local v331

                        v330, v331 = v328(v329, v330)

                        if v330 == nil then
                            break
                        end
                        if v331.AssetId and tonumber(v331.AssetId) then
                            _Remotes.Wear:InvokeServer(tonumber(v331.AssetId))
                            task.wait(0.3)
                        end
                    end

                    local _BodyColors = v319.Character:FindFirstChild('Body Colors')

                    if _BodyColors then
                        _Remotes.ChangeBodyColor:FireServer(tostring(_BodyColors.HeadColor))
                        task.wait(0.3)
                    end
                    if tonumber(v326.IdleAnimation) then
                        _Remotes.Wear:InvokeServer(tonumber(v326.IdleAnimation))
                        task.wait(0.3)
                    end

                    local _PlayersBag = v319:FindFirstChild('PlayersBag')

                    if _PlayersBag then
                        if _PlayersBag:FindFirstChild('RPName') and _PlayersBag.RPName.Value ~= '' then
                            _Remotes.RPNameText:FireServer('RolePlayName', _PlayersBag.RPName.Value)
                            task.wait(0.3)
                        end
                        if _PlayersBag:FindFirstChild('RPBio') and _PlayersBag.RPBio.Value ~= '' then
                            _Remotes.RPNameText:FireServer('RolePlayBio', _PlayersBag.RPBio.Value)
                            task.wait(0.3)
                        end
                        if _PlayersBag:FindFirstChild('RPNameColor') then
                            _Remotes.RPNameColor:FireServer('PickingRPNameColor', _PlayersBag.RPNameColor.Value)
                            task.wait(0.3)
                        end
                        if _PlayersBag:FindFirstChild('RPBioColor') then
                            _Remotes.RPNameColor:FireServer('PickingRPBioColor', _PlayersBag.RPBioColor.Value)
                            task.wait(0.3)
                        end
                    end

                    u1:Notify('Sucesso', 'Avatar copiado de ' .. u314)
                end
            end
        else
            u1:Notify('Erro', 'Nenhum jogador selecionado!', 3)
        end
    end,
})

local u334 = false
local u335 = nil
local u336 = {
    Color3.new(1, 0.215, 0.223),
    Color3.new(1, 0.419, 0.267),
    Color3.new(1, 0.681, 0.129),
    Color3.new(0.867, 1, 0.304),
    Color3.new(0.612, 1, 0.273),
    Color3.new(0.229, 1, 0.53),
    Color3.new(0.116, 0.754, 1),
    Color3.new(0, 0.078, 1),
    Color3.new(0.424, 0, 1),
    Color3.new(1, 0, 0.149),
}
local __1RPNam1eColo1r = game:GetService('ReplicatedStorage'):WaitForChild('RE'):WaitForChild('1RPNam1eColo1r')

v36:AddToggle({
    Name = 'Nome RGB (Tag)',
    Flag = 'RGBNameToggle',
    Callback = function(p338)
        u334 = p338

        if p338 then
            u335 = task.spawn(function()
                while u334 do
                    local v339, v340, v341 = ipairs(u336)

                    while true do
                        local v342

                        v341, v342 = v339(v340, v341)

                        if v341 == nil or not u334 then
                            break
                        end

                        __1RPNam1eColo1r:FireServer('PickingRPNameColor', v342)
                        task.wait(0.2)
                    end
                end
            end)
        elseif u335 then
            task.cancel(u335)
        end
    end,
})

local u343 = false
local u344 = nil
local u345 = {
    Color3.new(1, 0.292, 0.129),
    Color3.new(1, 0.498, 0.053),
    Color3.new(1, 0.995, 0.249),
    Color3.new(0.051, 1, 0.159),
    Color3.new(0.111, 0.809, 1),
    Color3.new(0.074, 0.044, 1),
    Color3.new(0.556, 0.123, 1),
    Color3.new(1, 0.002, 0.802),
    Color3.new(1, 0.029, 0.027),
}

v36:AddToggle({
    Name = 'Bio RGB (Tag)',
    Flag = 'RGBBioToggle',
    Callback = function(p346)
        u343 = p346

        if p346 then
            u344 = task.spawn(function()
                while u343 do
                    local v347, v348, v349 = ipairs(u345)

                    while true do
                        local v350

                        v349, v350 = v347(v348, v349)

                        if v349 == nil or not u343 then
                            break
                        end

                        __1RPNam1eColo1r:FireServer('PickingRPBioColor', v350)
                        task.wait(0.2)
                    end
                end
            end)
        elseif u344 then
            task.cancel(u344)
        end
    end,
})
v48:AddSection({
    'Informa\u{e7}\u{f5}es do FURIA HUB',
})
v48:AddParagraph({
    'Owner / Developer:',
    'BSX',
})
v48:AddParagraph({
    'Colabora\u{e7}\u{f5}es:',
    'RH XABLAU, RAEL, BRUTUS, LOLYTA & DAVI999',
})
v48:AddParagraph({
    'Voc\u{ea} est\u{e1} usando:',
    'FURIA HUB Brookhaven',
})

local u351 = 'Desconhecido'

pcall(function()
    if identifyexecutor then
        u351 = identifyexecutor()
    elseif syn and syn.get_executor_name then
        u351 = syn.get_executor_name()
    elseif getexecutorname then
        u351 = getexecutorname()
    end
end)
v48:AddParagraph({
    'Executor:',
    u351,
})
v48:AddSection({
    'Rejoin',
})
v48:AddButton({
    Name = 'Reentrar no mesmo servidor',
    Callback = function()
        game:GetService('TeleportService'):TeleportToPlaceInstance(game.PlaceId, game.JobId, _LocalPlayer)
    end,
})
v48:AddButton({
    Name = 'Reentrar em outro servidor',
    Callback = function()
        game:GetService('TeleportService'):Teleport(game.PlaceId)
    end,
})
v48:AddSection({
    'Script do Rael',
})
v48:AddButton({
    Name = 'Abrir Rael Hub',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Laelmano24/Rael-Hub/main/main.txt'))()
    end,
})
v48:AddSection({
    'Script do Brutus',
})
v48:AddButton({
    Name = 'Abrir BRUTUS HUB',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/codenixstudios/brutus-hub/script/Games/brookhaven.lua'))()
    end,
})
v48:AddSection({
    'Script do Coquette Hub',
})
v48:AddButton({
    Name = 'Abrir Coquette Hub',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Daivd977/Deivd999/refs/heads/main/pessal'))()
    end,
})
v48:AddSection({
    'Script do Cartola Hub',
})
v48:AddButton({
    Name = 'Abrir Cartola Hub',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Davi999z/Cartola-Hub/refs/heads/main/Brookhaven', true))()()
    end,
})
v48:AddSection({
    'Script do Pacote Fantasma',
})
v48:AddButton({
    Name = 'Abrir Pacote Fanstama',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/RHOFICIAL01/Projetos./refs/heads/main/Pacote.lua'))()
    end,
})
v49:AddSection({
    'Scripts variados para executar rapidamente',
})
v49:AddButton({
    'Infinite Yield',
    function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source', true))()
    end,
})
_ReplicatedStorage:WaitForChild('Remotes'):WaitForChild('Wear')
_ReplicatedStorage:WaitForChild('Remotes'):WaitForChild('ChangeCharacterBody')
_ReplicatedStorage:WaitForChild('Remotes'):WaitForChild('WearShirt')
_ReplicatedStorage:WaitForChild('Remotes'):WaitForChild('WearPants')
_ReplicatedStorage:WaitForChild('Remotes'):WaitForChild('ChangeBodyColor')

local function u367()
    local v352, v353, v354 = pairs(_Workspace:WaitForChild('Vehicles'):GetChildren())
    local v355 = {
        'Shark',
        'WaveRunner',
        'SailBoatFree',
        'SpeedBoatFree',
        'PoliceBoatChangeable',
        'MilitaryBoatFree',
        'PirateFree',
        'Jet',
        'Helicopter',
    }

    while true do
        local v356

        v354, v356 = v352(v353, v354)

        if v354 == nil then
            return
        end

        local v357, v358, v359 = pairs(v356:GetDescendants())

        while true do
            local v360

            v359, v360 = v357(v358, v359)

            if v359 == nil then
                break
            end
            if v360:IsA('BasePart') then
                local v361 = v360.Name:lower()
                local v362, v363, v364 = ipairs(v355)
                local v365 = false

                while true do
                    local v366

                    v364, v366 = v362(v363, v364)

                    if v364 == nil then
                        break
                    end
                    if v356.Name == v366 then
                        v365 = true

                        break
                    end
                end

                v360.CanCollide = v365 and (v360:IsA('Seat') or (v360:IsA('VehicleSeat') or v361:find('wheel')) or (v361:find('tire') or v361:find('chassis') or (v361:find('base') or v361:find('frame')) or (v361:find('hull') or v361:find('propeller') or (v361:find('rotor') or v361:find('wing'))))) or v360:IsA('Seat') or (v360:IsA('VehicleSeat') or v361:find('wheel')) or (v361:find('tire') or v361:find('chassis') or (v361:find('base') or v361:find('frame')))
            end
        end
    end
end

u39:AddToggle({
    Name = 'Anti Fling Ball',
    Flag = 'AntiFlingBallToggle',
    Callback = function(p368)
        (function()
            local _WorkspaceCom = _Workspace:FindFirstChild('WorkspaceCom')

            if _WorkspaceCom then
                _WorkspaceCom = _Workspace.WorkspaceCom:FindFirstChild('001_SoccerBalls')
            end
            if _WorkspaceCom then
                local v370, v371, v372 = pairs(_WorkspaceCom:GetChildren())

                while true do
                    local v373

                    v372, v373 = v370(v371, v372)

                    if v372 == nil then
                        break
                    end
                    if v373:IsA('BasePart') then
                        v373.CanCollide = not p368
                    end
                end
            end
        end)()

        if shared.antiFlingBallConn then
            shared.antiFlingBallConn:Disconnect()
        end

        shared.antiFlingBallConn = _Workspace:WaitForChild('WorkspaceCom'):WaitForChild('001_SoccerBalls').ChildAdded:Connect(function(p374)
            task.wait(0.3)

            if p374:IsA('BasePart') and p368 then
                p374.CanCollide = false
            end
        end)
    end,
})
u39:AddToggle({
    Name = 'Anti Fling Carros, Motos, Barcos, Avi\u{f5}es e Helic\u{f3}pteros',
    Flag = 'AntiFlingVehiclesToggle',
    Default = false,
    Callback = function(p375)
        local function u382(p376)
            local v377 = _LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()
            local v378, v379, v380 = ipairs(v377:GetDescendants())

            while true do
                local v381

                v380, v381 = v378(v379, v380)

                if v380 == nil then
                    break
                end
                if v381:IsA('BasePart') then
                    v381.CanTouch = p376
                end
            end
        end

        if p375 then
            u367()
            u382(false)
        else
            u382(true)
        end
        if shared.antiFlingCarConn then
            shared.antiFlingCarConn:Disconnect()
        end

        shared.antiFlingCarConn = _LocalPlayer.CharacterAdded:Connect(function()
            task.wait(1)

            if p375 then
                u382(false)
            else
                u382(true)
            end
        end)
    end,
})

local u383 = false
local u384 = nil

u39:AddToggle({
    Name = 'Anti Freeze',
    Flag = 'AntiFreezeToggle',
    Callback = function(p385)
        u383 = p385

        if u384 then
            u384:Disconnect()

            u384 = nil
        end
        if u383 then
            local _RunService3 = game:GetService('RunService')
            local _Camera = _Workspace:FindFirstChild('Camera')

            u384 = _RunService3.Stepped:Connect(function()
                if u383 and _Camera then
                    local v388 = _Camera
                    local v389, v390, v391 = ipairs(v388:GetChildren())

                    while true do
                        local u392

                        v391, u392 = v389(v390, v391)

                        if v391 == nil then
                            break
                        end
                        if u392.Name == 'water' then
                            pcall(function()
                                u392:Destroy()
                            end)
                        end
                    end
                end
            end)
        end
    end,
})

if shared.carVisualSafeConn then
    shared.carVisualSafeConn:Disconnect()
end

shared.carVisualSafeConn = _Workspace.Vehicles.ChildAdded:Connect(function(p393)
    task.wait(0.5)

    local _Flags = u39.Flags

    if _Flags then
        _Flags = u39.Flags.AntiFlingVehiclesToggle
    end
    if _Flags then
        local v395, v396, v397 = pairs(p393:GetDescendants())
        local v398 = {
            'Shark',
            'WaveRunner',
            'SailBoatFree',
            'SpeedBoatFree',
            'PoliceBoatChangeable',
            'MilitaryBoatFree',
            'PirateFree',
            'Jet',
            'Helicopter',
        }

        while true do
            local v399

            v397, v399 = v395(v396, v397)

            if v397 == nil then
                break
            end
            if v399:IsA('BasePart') then
                local v400 = v399.Name:lower()
                local v401, v402, v403 = ipairs(v398)
                local v404 = false

                while true do
                    local v405

                    v403, v405 = v401(v402, v403)

                    if v403 == nil then
                        break
                    end
                    if p393.Name == v405 then
                        v404 = true

                        break
                    end
                end

                v399.CanCollide = v404 and (v399:IsA('Seat') or (v399:IsA('VehicleSeat') or v400:find('wheel')) or (v400:find('tire') or v400:find('chassis') or (v400:find('base') or v400:find('frame')) or (v400:find('hull') or v400:find('propeller') or (v400:find('rotor') or v400:find('wing'))))) or v399:IsA('Seat') or (v399:IsA('VehicleSeat') or v400:find('wheel')) or (v400:find('tire') or v400:find('chassis') or (v400:find('base') or v400:find('frame')))
            end
        end
    end
end)

local v406 = v29:MakeTab({
    'Lag Server',
    'alert',
})

v406:AddSection({
    'Funcionalidades para causar lag no servidor',
})
v406:AddParagraph({
    'Aviso:',
    'Use com cuidado, pois essas a\u{e7}\u{f5}es podem violar os Termos de Servi\u{e7}o do Roblox e resultar em banimento.',
})

local _Players4 = game:GetService('Players')
local _RunService4 = game:GetService('RunService')
local _LocalPlayer6 = _Players4.LocalPlayer
local u410 = Vector3.new(-117.5, 32.4, 29.45)
local u411 = false
local u412 = nil

local function u416()
    local _WorkspaceCom2 = _Workspace:FindFirstChild('WorkspaceCom')
    local v414 = _WorkspaceCom2 and _WorkspaceCom2:FindFirstChild('001_GiveTools')

    if v414 then
        local _Laptop = v414:FindFirstChild('Laptop')

        if _Laptop and _Laptop:FindFirstChild('ClickDetector') then
            return _Laptop
        end
    end

    return nil
end

local u417 = v406:AddToggle({
    Name = '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Lag Server Laptop',
    Description = 'Faz spam de laptops para travar o servidor',
    Default = false,
})
local v418 = u417

u417.Callback(v418, function(p419)
    u411 = p419

    if u411 then
        local u420 = u416()

        if not u420 then
            u411 = false

            u417:Set(false)
            u1:Notify('Erro', 'Laptop n\u{e3}o encontrado!', 3)

            return
        end

        u412 = _RunService4.Heartbeat:Connect(function()
            local _Character8 = _LocalPlayer6.Character

            if not (_Character8 and _Character8:FindFirstChild('HumanoidRootPart')) then
                _Character8 = _LocalPlayer6.CharacterAdded:Wait()
            end
            if _Character8 and _Character8:FindFirstChild('HumanoidRootPart') then
                _Character8.HumanoidRootPart.CFrame = CFrame.new(u410)
            end

            u420 = u416()

            if u420 and u420:FindFirstChild('ClickDetector') then
                pcall(function()
                    fireclickdetector(u420.ClickDetector)
                end)
            end

            wait(0.3)
        end)
    elseif u412 then
        u412:Disconnect()

        u412 = nil
    end
end)

local u422 = Vector3.new(-471.24, 3.8, -152.46)
local u423 = false
local u424 = nil

local function u428()
    local _WorkspaceCom3 = _Workspace:FindFirstChild('WorkspaceCom')
    local v426 = _WorkspaceCom3 and _WorkspaceCom3:FindFirstChild('001_GiveTools')

    if v426 then
        local _FireX = v426:FindFirstChild('FireX')

        if _FireX and _FireX:FindFirstChild('ClickDetector') then
            return _FireX
        end
    end

    return nil
end

local u429 = v406:AddToggle({
    Name = '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Lag Server Extintor',
    Description = 'Faz spam de extintores para travar o servidor',
    Default = false,
})
local v430 = u429

u429.Callback(v430, function(p431)
    u423 = p431

    if u423 then
        local u432 = u428()

        if not u432 then
            u423 = false

            u429:Set(false)
            u1:Notify('Erro', 'Extintor n\u{e3}o encontrado!', 3)

            return
        end

        u424 = _RunService4.Heartbeat:Connect(function()
            local _Character9 = _LocalPlayer6.Character

            if not (_Character9 and _Character9:FindFirstChild('HumanoidRootPart')) then
                _Character9 = _LocalPlayer6.CharacterAdded:Wait()
            end
            if _Character9 and _Character9:FindFirstChild('HumanoidRootPart') then
                _Character9.HumanoidRootPart.CFrame = CFrame.new(u422)
            end

            u432 = u428()

            if u432 and u432:FindFirstChild('ClickDetector') then
                pcall(function()
                    fireclickdetector(u432.ClickDetector)
                end)
            end

            wait(0.3)
        end)
    elseif u424 then
        u424:Disconnect()

        u424 = nil
    end
end)

local u434 = Vector3.new(-141.42, -29.97, 243.2)
local u435 = false
local u436 = nil

local function u441()
    local _WorkspaceCom4 = _Workspace:FindFirstChild('WorkspaceCom')

    if _WorkspaceCom4 then
        local __001_CriminalWeapons = _WorkspaceCom4:FindFirstChild('001_CriminalWeapons')
        local v439 = __001_CriminalWeapons and __001_CriminalWeapons:FindFirstChild('GiveTools')

        if v439 then
            local _Bomb = v439:FindFirstChild('Bomb')

            if _Bomb and _Bomb:FindFirstChild('ClickDetector') then
                return _Bomb
            end
        end
    end

    return nil
end

local u442 = v406:AddToggle({
    Name = '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Lag Server Bomba',
    Description = 'Faz spam de bombas para travar o servidor',
    Default = false,
})
local v443 = u442

u442.Callback(v443, function(p444)
    u435 = p444

    if u435 then
        local u445 = u441()

        if not u445 then
            u435 = false

            u442:Set(false)
            u1:Notify('Erro', 'Bomba n\u{e3}o encontrada!', 3)

            return
        end

        u436 = _RunService4.Heartbeat:Connect(function()
            local _Character10 = _LocalPlayer6.Character

            if not (_Character10 and _Character10:FindFirstChild('HumanoidRootPart')) then
                _Character10 = _LocalPlayer6.CharacterAdded:Wait()
            end
            if _Character10 and _Character10:FindFirstChild('HumanoidRootPart') then
                _Character10.HumanoidRootPart.CFrame = CFrame.new(u434)
            end

            u445 = u441()

            if u445 and u445:FindFirstChild('ClickDetector') then
                pcall(function()
                    fireclickdetector(u445.ClickDetector)
                end)
            end

            wait(0.3)
        end)
    elseif u436 then
        u436:Disconnect()

        u436 = nil
    end
end)

local u447 = Vector3.new(-340.68, 3.04, 28.59)
local u448 = false
local u449 = nil

local function u453()
    local _WorkspaceCom5 = _Workspace:FindFirstChild('WorkspaceCom')
    local v451 = _WorkspaceCom5 and _WorkspaceCom5:FindFirstChild('001_GiveTools')

    if v451 then
        local _Stretcher = v451:FindFirstChild('Stretcher')

        if _Stretcher and _Stretcher:FindFirstChild('ClickDetector') then
            return _Stretcher
        end
    end

    return nil
end

local u454 = v406:AddToggle({
    Name = '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Lag Server Maca',
    Description = 'Faz spam de macas para travar o servidor',
    Default = false,
})
local v455 = u454

u454.Callback(v455, function(p456)
    u448 = p456

    if u448 then
        local u457 = u453()

        if not u457 then
            u448 = false

            u454:Set(false)
            u1:Notify('Erro', 'Maca n\u{e3}o encontrada!', 3)

            return
        end

        u449 = _RunService4.Heartbeat:Connect(function()
            local _Character11 = _LocalPlayer6.Character

            if not (_Character11 and _Character11:FindFirstChild('HumanoidRootPart')) then
                _Character11 = _LocalPlayer6.CharacterAdded:Wait()
            end
            if _Character11 and _Character11:FindFirstChild('HumanoidRootPart') then
                _Character11.HumanoidRootPart.CFrame = CFrame.new(u447)
            end

            u457 = u453()

            if u457 and u457:FindFirstChild('ClickDetector') then
                pcall(function()
                    fireclickdetector(u457.ClickDetector)
                end)
            end

            wait(0.3)
        end)
    elseif u449 then
        u449:Disconnect()

        u449 = nil
    end
end)

local u459 = v29:MakeTab({
    'Anti Lag Server',
    'alert',
})
local v460 = u459

u459.AddSection(v460, {
    'Prote\u{e7}\u{e3}o contra lag server de outros scripts',
})

local u461 = {
    Laptop = false,
    FireX = false,
    Bomb = false,
    Stretcher = false,
}
local u462 = {}

local function u476(p463, p464)
    local function u473(p465)
        p465.ChildAdded:Connect(function(p466)
            if u461[p464] and p466.Name == p464 then
                local v467 = p465
                local v468, v469, v470 = ipairs(v467:GetChildren())
                local v471 = 0

                while true do
                    local v472

                    v470, v472 = v468(v469, v470)

                    if v470 == nil then
                        break
                    end
                    if v472.Name == p464 then
                        v471 = v471 + 1

                        if v471 > 10 then
                            v472.Parent = nil
                        end
                    end
                end
            end
        end)
    end

    local _Backpack2 = p463:FindFirstChild('Backpack')

    if _Backpack2 then
        u473(_Backpack2)
    end
    if p463.Character then
        u473(p463.Character)
    end

    p463.CharacterAdded:Connect(function(p475)
        u473(p475)
    end)
end
local function u484(p477)
    local v478 = _Players4
    local v479, v480, v481 = ipairs(v478:GetPlayers())

    while true do
        local v482

        v481, v482 = v479(v480, v481)

        if v481 == nil then
            break
        end

        u476(v482, p477)
    end

    u462[p477] = _Players4.PlayerAdded:Connect(function(p483)
        u476(p483, p477)
    end)
end
local function u486(p485)
    if u462[p485] then
        u462[p485]:Disconnect()

        u462[p485] = nil
    end
end
local function v490(p487, p488)
    u459:AddToggle({
        Name = p487,
        Flag = 'AntiLag_' .. p488,
        Default = false,
        Callback = function(p489)
            u461[p488] = p489

            if p489 then
                u484(p488)
                u1:Notify('Anti Lag Server', p487 .. ' limitado a 10 vis\u{ed}veis!')
            else
                u486(p488)
                u1:Notify('Anti Lag Server', p487 .. ' sem limite!')
            end
        end,
    })
end

v490('Anti Lag Laptop', 'Laptop')
v490('Anti Lag Extintor', 'FireX')
v490('Anti Lag Bomba', 'Bomb')
v490('Anti Lag Maca', 'Stretcher')

local _ReplicatedStorage4 = game:GetService('ReplicatedStorage')
local _LocalPlayer7 = game:GetService('Players').LocalPlayer
local u493 = {
    Speed = 3,
    States = {},
}

local function u495()
    local v494 = tick() * u493.Speed % 5 / 5

    return Color3.fromHSV(v494, 1, 1)
end
local function u498(p496)
    local _StateKey = p496.StateKey

    u493.States[_StateKey] = true

    task.spawn(function()
        while u493.States[_StateKey] do
            if not (_LocalPlayer7 and _LocalPlayer7.Parent) then
                u493.States[_StateKey] = false

                break
            end

            p496.Action()
            task.wait(p496.Delay)
        end
    end)
end
local function v502(p499, p500)
    p499:AddToggle({
        Name = p500.Name,
        Description = p500.Description,
        Default = false,
        Callback = function(p501)
            if p501 then
                u498(p500)
            else
                u493.States[p500.StateKey] = false
            end
        end,
    })
end

if TabInfo then
    TabInfo:AddSection({
        'Configura\u{e7}\u{f5}es RGB',
    })
    TabInfo:AddSlider({
        Name = 'Velocidade RGB',
        Description = 'Ajusta a velocidade do efeito RGB',
        Min = 1,
        Max = 30,
        Increase = 1,
        Default = u493.Speed,
        Callback = function(p503)
            u493.Speed = p503
        end,
    })
end
if v36 then
    v36:AddSection({
        'RGB Avatar',
    })
    v502(v36, {
        Name = 'RGB Corpo',
        Description = 'Aplica efeito RGB no corpo do personagem.',
        StateKey = 'body',
        Delay = 0.6,
        Action = function()
            pcall(function()
                local v504 = u495()
                local v505 = BrickColor.new(v504)

                _ReplicatedStorage4.Remotes.ChangeBodyColor:FireServer(v505.Name)
            end)
        end,
    })
    v502(v36, {
        Name = 'RGB Cabelo',
        Description = 'Aplica efeito RGB no cabelo.',
        StateKey = 'hair',
        Delay = 0.5,
        Action = function()
            pcall(function()
                _ReplicatedStorage4.RE['1Max1y']:FireServer('ChangeHairColor2', u495())
            end)
        end,
    })
end
if v35 then
    v35:AddSection({
        'RGB Casa',
    })
    v502(v35, {
        Name = 'RGB Casa',
        Description = 'Aplica efeito RGB na sua casa.',
        StateKey = 'house',
        Delay = 0.1,
        Action = function()
            pcall(function()
                _ReplicatedStorage4.RE['1Player1sHous1e']:FireServer('ColorPickHouse', u495())
            end)
        end,
    })
end

local v506 = v29:MakeTab({
    'FE',
    'user',
})

v506:AddSection({
    'FE Personagens Hackers',
})
v506:AddButton({
    Name = 'Ativar personagem Goner',
    Description = 'Ativa o personagem Goner FE.',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Dboas123432sx/personagem/refs/heads/main/goner'))()
    end,
})
v506:AddButton({
    Name = 'Ativar personagem 1x1x1x1',
    Description = 'Ativa o personagem 1x1x1x1 FE.',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Dboas123432sx/personagem/refs/heads/main/1x1x1x1'))()
    end,
})
v506:AddSection({
    'FE Personagens Flash',
})
v506:AddButton({
    Name = 'Ativar personagem Black Flash',
    Description = 'Ativa o personagem Black Flash FE.',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Dboas123432sx/personagem/refs/heads/main/Black%20Flash'))()
    end,
})
v506:AddButton({
    Name = 'Ativar personagem Flash',
    Description = 'Ativa o personagem Flash FE.',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Dboas123432sx/personagem/refs/heads/main/Flash%20original'))()
    end,
})
v506:AddButton({
    Name = 'Ativar personagem God Flash',
    Description = 'Ativa o personagem God Flash FE.',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Dboas123432sx/personagem/refs/heads/main/GOD%20FLASH'))()
    end,
})
v506:AddButton({
    Name = 'Ativar personagem Zoom Flash',
    Description = 'Ativa o personagem Zoom Flash FE.',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Dboas123432sx/personagem/refs/heads/main/Zoom%20Flash'))()
    end,
})
v506:AddButton({
    Name = 'Ativar personagem Flash Reverso',
    Description = 'Ativa o personagem Flash Reverso FE.',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Dboas123432sx/personagem/refs/heads/main/flash%20reverso%20slk%20compen'))()
    end,
})
