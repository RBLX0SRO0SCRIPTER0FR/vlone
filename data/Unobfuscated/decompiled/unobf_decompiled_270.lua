
local v1 = loadstring(game:HttpGetAsync('https://raw.githubusercontent.com/3345-c-a-t-s-u-s/Acrylic/refs/heads/main/source'))()
local _CreateWindow = v1.CreateWindow
local v3 = {
    Title = v1.TextEffect:AddColor('EternalHub - ', Color3.fromRGB(0, 255, 255)) .. v1.TextEffect:AddColor('Creador -', Color3.fromRGB(0, 255, 255)) .. v1.TextEffect:AddColor(' Vixx77', Color3.fromRGB(0, 255, 255)),
    Logo = 'rbxassetid://131286865357525',
}
local v4 = _CreateWindow(v1, v3)
local v5 = v4:AddTab({
    Title = 'Jugador',
    Icon = 'rbxassetid://10747373176',
})

_G.acast = false
_G.ashake = false
_G.areel = true
_G.asell = false
_G.asellinhand = false
_G.freezep = false
_G.smerchant = 'DefaultMerchant'
_G.plspeed = 16
_G.pljump = 50

local u6 = 'Legit'
local u7 = 'Tap Tap Legit'

v5:AddToggle({
    Title = 'Lanzamiento Autom\u{e1}tico',
    Default = false,
    Callback = function(p8)
        _G.acast = p8

        if p8 then
            spawn(function()
                if u6 ~= 'Legit' then
                    if u6 ~= 'No Legit' then
                        if u6 == 'R\u{e1}pido' then
                            local _LocalPlayer = game.Players.LocalPlayer
                            local v10 = nil

                            while _G.acast do
                                local v11

                                if _LocalPlayer.Character and _LocalPlayer.Character:FindFirstChildOfClass('Tool') then
                                    v11 = _LocalPlayer.Character:FindFirstChildOfClass('Tool')
                                else
                                    local v12, v13, v14 = ipairs(_LocalPlayer.Backpack:GetChildren())

                                    while true do
                                        v14, v11 = v12(v13, v14)

                                        if v14 == nil then
                                            v11 = v10

                                            break
                                        end
                                        if v11.Name:find('Rod') then
                                            break
                                        end
                                    end
                                end
                                if v11 then
                                    if v11.Parent ~= _LocalPlayer.Character then
                                        v11.Parent = _LocalPlayer.Character
                                    end
                                    if v11:FindFirstChild('events') and v11.events:FindFirstChild('cast') then
                                        v11.events.cast:FireServer(100, 1)
                                    end
                                end

                                wait(0.1)

                                v10 = v11
                            end
                        end
                    else
                        local _LocalPlayer2 = game.Players.LocalPlayer
                        local v16 = nil

                        while _G.acast do
                            local v17

                            if _LocalPlayer2.Character and _LocalPlayer2.Character:FindFirstChildOfClass('Tool') then
                                v17 = _LocalPlayer2.Character:FindFirstChildOfClass('Tool')
                            else
                                local v18, v19, v20 = ipairs(_LocalPlayer2.Backpack:GetChildren())

                                while true do
                                    v20, v17 = v18(v19, v20)

                                    if v20 == nil then
                                        v17 = v16

                                        break
                                    end
                                    if v17.Name:find('Rod') then
                                        break
                                    end
                                end
                            end
                            if v17 then
                                if v17.Parent ~= _LocalPlayer2.Character then
                                    v17.Parent = _LocalPlayer2.Character
                                end
                                if v17:FindFirstChild('events') and v17.events:FindFirstChild('cast') then
                                    v17.events.cast:FireServer(100, 1)
                                end
                            end

                            wait(0.5)

                            v16 = v17
                        end
                    end
                else
                    local _Character = game.Players.LocalPlayer.Character
                    local u22

                    if _Character then
                        u22 = _Character:FindFirstChild('HumanoidRootPart')
                    else
                        u22 = _Character
                    end

                    local _VirtualInputManager = game:GetService('VirtualInputManager')

                    if not _VirtualInputManager then
                        warn('VirtualInputManager no encontrado.')

                        return
                    end

                    local function v27()
                        if _Character and u22 then
                            local _Tool = _Character:FindFirstChildOfClass('Tool')

                            if _Tool and not _Tool:FindFirstChild('bobber') then
                                _VirtualInputManager:SendMouseButtonEvent(0, 0, 0, true, game.Players.LocalPlayer, 0)
                                u22.ChildAdded:Connect(function(p25)
                                    if p25 and (p25.Name == 'power' and p25:FindFirstChild('powerbar')) then
                                        p25.powerbar.bar.Changed:Connect(function(p26)
                                            if p26 == 'Size' and p25.powerbar.bar.Size == UDim2.new(1, 0, 1, 0) then
                                                _VirtualInputManager:SendMouseButtonEvent(0, 0, 0, false, game.Players.LocalPlayer, 0)
                                            end
                                        end)
                                    end
                                end)
                            end
                        end

                        task.wait(0.5)
                    end

                    while _G.acast do
                        v27()
                    end
                end
            end)
        else
            print('Lanzamiento autom\u{e1}tico desactivado.')
        end
    end,
})
v5:AddDropdown({
    Title = 'Modo de Lanzamiento',
    Values = {
        'Legit',
        'No Legit',
        'R\u{e1}pido',
    },
    Default = 'Legit',
    Multi = false,
    Callback = function(p28)
        u6 = p28

        print('Modo de lanzamiento seleccionado: ' .. p28)
    end,
})
v5:AddToggle({
    Title = 'Activar Tap Autom\u{e1}tico',
    Default = false,
    Callback = function(p29)
        _G.ashake = p29

        if p29 then
            spawn(function()
                if u7 ~= 'Tap Tap Legit' then
                    if u7 == 'Tap Tap No Legit' then
                        local _LocalPlayer3 = game.Players.LocalPlayer
                        local _PlayerGui = _LocalPlayer3:FindFirstChild('PlayerGui')
                        local _VirtualInputManager2 = game:GetService('VirtualInputManager')

                        while _G.ashake do
                            xpcall(function()
                                local _shakeui = _PlayerGui:FindFirstChild('shakeui')

                                if _shakeui then
                                    local _safezone = _shakeui:FindFirstChild('safezone')

                                    if _safezone then
                                        _safezone = _safezone:FindFirstChild('button')
                                    end

                                    local _AbsolutePosition = _safezone.AbsolutePosition
                                    local _AbsoluteSize = _safezone.AbsoluteSize

                                    _VirtualInputManager2:SendMouseButtonEvent(_AbsolutePosition.X + _AbsoluteSize.X / 2, _AbsolutePosition.Y + _AbsoluteSize.Y / 2, 0, true, _LocalPlayer3, 0)
                                    _VirtualInputManager2:SendMouseButtonEvent(_AbsolutePosition.X + _AbsoluteSize.X / 2, _AbsolutePosition.Y + _AbsoluteSize.Y / 2, 0, false, _LocalPlayer3, 0)
                                end
                            end, function(p37)
                                warn('Error en Tap Tap No Legit: ' .. tostring(p37))
                            end)
                            wait(0.01)
                        end
                    end
                else
                    while _G.ashake do
                        local _LocalPlayer4 = game.Players.LocalPlayer
                        local v39 = _LocalPlayer4.PlayerGui:FindFirstChild('shakeui') and _LocalPlayer4.PlayerGui.shakeui:FindFirstChild('safezone')

                        if v39 then
                            v39 = _LocalPlayer4.PlayerGui.shakeui.safezone:FindFirstChild('button')
                        end
                        if v39 then
                            game:GetService('GuiService').SelectedObject = v39

                            if game:GetService('GuiService').SelectedObject == v39 then
                                game:GetService('VirtualInputManager'):SendKeyEvent(true, Enum.KeyCode.Return, false, _LocalPlayer4)
                                game:GetService('VirtualInputManager'):SendKeyEvent(false, Enum.KeyCode.Return, false, _LocalPlayer4)
                            end
                        end

                        wait(0.01)
                    end
                end
            end)
        else
            print('Tap Autom\u{e1}tico desactivado.')
        end
    end,
})
v5:AddDropdown({
    Title = 'Modo de Tap',
    Values = {
        'Tap Tap Legit',
        'Tap Tap No Legit',
    },
    Default = 'Tap Tap Legit',
    Multi = false,
    Callback = function(p40)
        u7 = p40

        print('Modo de Tap seleccionado: ' .. p40)
    end,
})

local _RunService = game:GetService('RunService')
local _Players = game:GetService('Players')
local _ReplicatedStorage = game:GetService('ReplicatedStorage')
local _PlayerGui2 = _Players.LocalPlayer:WaitForChild('PlayerGui')
local u45 = false
local u46 = nil

local function u47()
    _ReplicatedStorage.events['reelfinished ']:FireServer(unpack({100, true}))
end
local function u48()
    if not u46 and u45 then
        u46 = _RunService.RenderStepped:Connect(u47)
    end
end
local function u49()
    if u46 then
        u46:Disconnect()

        u46 = nil
    end
end

_PlayerGui2.DescendantAdded:Connect(function(p50)
    if u45 and p50.Name == 'reel' then
        u48()
    end
end)
_PlayerGui2.DescendantRemoving:Connect(function(p51)
    if p51.Name == 'reel' then
        u49()
    end
end)
v5:AddToggle({
    Title = 'Pesca autom\u{e1}tica',
    Default = false,
    Callback = function(p52)
        u45 = p52

        if p52 then
            u48()
        else
            u49()
        end
    end,
})

if u45 and _PlayerGui2:FindFirstChild('reel') then
    u48()
end

local function u56()
    local _LocalPlayer5 = game.Players.LocalPlayer
    local v54 = nil
    local v55 = nil

    while _G.freezep do
        if _LocalPlayer5 and _LocalPlayer5.Character and _LocalPlayer5.Character:FindFirstChild('HumanoidRootPart') then
            if not v55 then
                v55 = _LocalPlayer5.Character.HumanoidRootPart.CFrame
                v54 = _LocalPlayer5.Character:FindFirstChildOfClass('Humanoid')

                if v54 then
                    v54.WalkSpeed = 0
                    v54.JumpPower = 0
                end
            end

            _LocalPlayer5.Character.HumanoidRootPart.CFrame = v55
        end

        wait(0.01)
    end

    if v54 then
        v54.WalkSpeed = _G.plspeed
        v54.JumpPower = _G.pljump
    end
end

v5:AddButton({
    Title = 'Vender todo',
    Callback = function()
        SellAll()
    end,
})

local u57 = false

function SellAll()
    local _Character2 = game.Players.LocalPlayer.Character

    if _Character2 then
        local _HumanoidRootPart = _Character2:WaitForChild('HumanoidRootPart')
        local _CFrame = _HumanoidRootPart.CFrame
        local v61 = CFrame.new(464, 151, 232)
        local v62 = u57

        u57 = false
        _HumanoidRootPart.CFrame = v61

        task.wait(0.5)

        local _events = game:GetService('ReplicatedStorage'):FindFirstChild('events')

        if _events then
            _events = game:GetService('ReplicatedStorage').events:FindFirstChild('SellAll')
        end
        if _events and _events:IsA('RemoteFunction') then
            print('Invocando el evento SellAll...')

            if _events:InvokeServer() then
                print('Venta de todo completada con \u{e9}xito.')
            else
                warn('La venta de todo no fue exitosa.')
            end
        else
            warn("No se encontr\u{f3} el evento 'SellAll' en ReplicatedStorage.")
        end

        task.wait(1)

        _HumanoidRootPart.CFrame = _CFrame

        if v62 then
            u57 = true

            rememberPosition()
        end
    end
end

v5:AddToggle({
    Title = 'Venta de objeto en mano',
    Default = false,
    Callback = function(p64)
        _G.asellinhand = p64

        if p64 then
            spawn(function()
                while _G.asellinhand do
                    local _events2 = game:GetService('ReplicatedStorage'):FindFirstChild('events')

                    if _events2 then
                        _events2 = game:GetService('ReplicatedStorage').events:FindFirstChild('Sell')
                    end
                    if _events2 and _events2:IsA('RemoteFunction') then
                        local _LocalPlayer6 = game.Players.LocalPlayer
                        local _Character3 = _LocalPlayer6.Character

                        if _Character3 then
                            _Character3 = _LocalPlayer6.Character:FindFirstChildOfClass('Tool')
                        end
                        if _Character3 then
                            print('Vendiendo el objeto en la mano: ' .. _Character3.Name)

                            if _events2:InvokeServer(_Character3) then
                                print('Venta exitosa: ' .. _Character3.Name)
                            else
                                warn('La venta no fue exitosa para: ' .. _Character3.Name)
                            end
                        else
                            warn('No hay ning\u{fa}n objeto en la mano del jugador para vender.')
                        end
                    else
                        warn("No se encontr\u{f3} el evento 'Sell' en ReplicatedStorage.")
                    end

                    wait(0.1)
                end
            end)
        end
    end,
})
v5:AddToggle({
    Title = 'Eliminar Ox\u{ed}geno, Ox\u{ed}geno Peaks y Temperatura',
    CurrentValue = false,
    Callback = function(p68)
        local _LocalPlayer7 = game:GetService('Players').LocalPlayer

        local function u73()
            local v70 = workspace:FindFirstChild(_LocalPlayer7.Name)

            if v70 then
                v70 = workspace[_LocalPlayer7.Name]:FindFirstChild('oxygen')
            end

            local v71 = workspace:FindFirstChild(_LocalPlayer7.Name)

            if v71 then
                v71 = workspace[_LocalPlayer7.Name]:FindFirstChild('oxygen(peaks)')
            end

            local v72 = workspace:FindFirstChild(_LocalPlayer7.Name)

            if v72 then
                v72 = workspace[_LocalPlayer7.Name]:FindFirstChild('temperature')
            end
            if v70 then
                v70:Destroy()
                print('Ox\u{ed}geno eliminado.')
            end
            if v71 then
                v71:Destroy()
                print('Ox\u{ed}geno Peaks eliminado.')
            end
            if v72 then
                v72:Destroy()
                print('Sistema de temperatura eliminado.')
            end
        end

        if p68 then
            u73()
        end

        _LocalPlayer7.CharacterAdded:Connect(function()
            if p68 then
                u73()
            end
        end)
    end,
})
v5:AddToggle({
    Title = 'Congelar jugador',
    Default = false,
    Callback = function(p74)
        _G.freezep = p74

        if p74 then
            spawn(u56)
        end
    end,
})
game:GetService('RunService')

local _Players2 = game:GetService('Players')
local _UserInputService = game:GetService('UserInputService')
local _StarterGui = game:GetService('StarterGui')
local _LocalPlayer8 = _Players2.LocalPlayer
local u79 = false
local _N = Enum.KeyCode.N

local function u82(p81)
    _StarterGui:SetCore('SendNotification', {
        Title = 'Notificaci\u{f3}n',
        Text = p81,
        Duration = 3,
    })
end
local function u92()
    local _Character4 = _LocalPlayer8.Character

    if _Character4 and _Character4:FindFirstChildOfClass('Humanoid') then
        if u79 then
            local v84, v85, v86 = pairs(_Character4:GetChildren())

            while true do
                local v87

                v86, v87 = v84(v85, v86)

                if v86 == nil then
                    break
                end
                if v87:IsA('BasePart') then
                    v87.CanCollide = false
                end
            end
        else
            local v88, v89, v90 = pairs(_Character4:GetChildren())

            while true do
                local v91

                v90, v91 = v88(v89, v90)

                if v90 == nil then
                    break
                end
                if v91:IsA('BasePart') then
                    v91.CanCollide = true
                end
            end
        end
    end
end

v5:AddToggle({
    Title = 'No Clip',
    Default = false,
    Callback = function(p93)
        u79 = p93

        u92()

        if u79 then
            u82('No Clip Activado')
            print('No Clip Activado')
        else
            u82('No Clip Desactivado')
            print('No Clip Desactivado')
        end
    end,
})
v5:AddTextbox({
    Title = 'Tecla para Activar No Clip',
    Default = 'N',
    TextDisappear = false,
    Callback = function(p94)
        local v95, v96 = pcall(function()
            return Enum.KeyCode[p94]
        end)

        if v95 and v96 then
            _N = v96

            u82('Tecla de activaci\u{f3}n de No Clip cambiada a: ' .. p94)
        else
            u82('Tecla inv\u{e1}lida. Usa una tecla v\u{e1}lida.')
        end
    end,
})
_UserInputService.InputBegan:Connect(function(p97, p98)
    if p97.KeyCode == _N and not p98 then
        u79 = not u79

        u92()
        u82(u79 and 'No Clip Activado' or 'No Clip Desactivado')
    end
end)
v5:AddToggle({
    Title = 'Caminar sobre el Agua',
    Default = false,
    Callback = function(p99)
        local v100, v101, v102 = pairs(workspace.zones.fishing:GetChildren())

        while true do
            local v103

            v102, v103 = v100(v101, v102)

            if v102 == nil then
                break
            end
            if v103.Name == 'Ocean' or (v103.Name == 'Desolate Deep' or v103.Name == 'The Depths') then
                v103.CanCollide = p99
            end
        end

        print('Caminar sobre el Agua: ' .. tostring(p99))
        u82('Caminar sobre el Agua: ' .. (p99 and 'Activado' or 'Desactivado'))
    end,
})
v5:AddSlider({
    Title = 'Velocidad al Caminar',
    Default = 16,
    Min = 0,
    Max = 777,
    Callback = function(p104)
        local _LocalPlayer9 = game.Players.LocalPlayer

        if _LocalPlayer9 and _LocalPlayer9.Character and _LocalPlayer9.Character:FindFirstChild('Humanoid') then
            if p104 == 0 then
                _LocalPlayer9.Character.Humanoid.WalkSpeed = 16

                print('Velocidad al Caminar restablecida a su valor predeterminado (16).')
            else
                _LocalPlayer9.Character.Humanoid.WalkSpeed = p104

                print('Velocidad al Caminar ajustada a: ' .. p104)
            end
        end
    end,
})
v5:AddSlider({
    Title = 'Fuerza del Salto',
    Default = 50,
    Min = 0,
    Max = 777,
    Callback = function(p106)
        local _LocalPlayer10 = game.Players.LocalPlayer

        if _LocalPlayer10 and _LocalPlayer10.Character and _LocalPlayer10.Character:FindFirstChild('Humanoid') then
            if p106 == 0 then
                _LocalPlayer10.Character.Humanoid.JumpPower = 50

                print('Fuerza del Salto restablecida a su valor predeterminado (50).')
            else
                _LocalPlayer10.Character.Humanoid.JumpPower = p106

                print('Fuerza del Salto ajustada a: ' .. p106)
            end
        end
    end,
})

local _RunService2 = game:GetService('RunService')
local _Stats = game:GetService('Stats')
local _LocalPlayer11 = game.Players.LocalPlayer
local _ScreenGui = Instance.new('ScreenGui', _LocalPlayer11.PlayerGui)
local u112 = nil
local u113 = false
local u114 = {}
local u115 = {}
local u116 = 1
local u117 = 10

local function u126()
    if not u112 then
        u112 = Instance.new('Frame')
        u112.Size = UDim2.new(0, 100, 0, 30)
        u112.Position = UDim2.new(0, 10, 1, -40)
        u112.BackgroundTransparency = 0.5
        u112.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        u112.BorderSizePixel = 0
        u112.Parent = _ScreenGui

        if not u112:FindFirstChild('FPSLabel') then
            local _TextLabel = Instance.new('TextLabel', u112)

            _TextLabel.Name = 'FPSLabel'
            _TextLabel.Size = UDim2.new(1, 0, 0.5, 0)
            _TextLabel.Position = UDim2.new(0, 0, 0, 0)
            _TextLabel.BackgroundTransparency = 1
            _TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
            _TextLabel.TextScaled = true
            _TextLabel.Font = Enum.Font.SourceSansBold
        end
        if not u112:FindFirstChild('PingLabel') then
            local _TextLabel2 = Instance.new('TextLabel', u112)

            _TextLabel2.Name = 'PingLabel'
            _TextLabel2.Size = UDim2.new(1, 0, 0.5, 0)
            _TextLabel2.Position = UDim2.new(0, 0, 0.5, 0)
            _TextLabel2.BackgroundTransparency = 1
            _TextLabel2.TextColor3 = Color3.fromRGB(255, 255, 255)
            _TextLabel2.TextScaled = true
            _TextLabel2.Font = Enum.Font.SourceSansBold
        end

        local u120 = nil
        local u121 = nil
        local u122 = nil

        u112.InputBegan:Connect(function(p123)
            if p123.UserInputType == Enum.UserInputType.MouseButton1 or p123.UserInputType == Enum.UserInputType.Touch then
                u120 = true
                u121 = p123.Position
                u122 = u112.Position

                p123.Changed:Connect(function()
                    if p123.UserInputState == Enum.UserInputState.End then
                        u120 = false
                    end
                end)
            end
        end)
        u112.InputChanged:Connect(function(p124)
            if u120 and (p124.UserInputType == Enum.UserInputType.MouseMovement or p124.UserInputType == Enum.UserInputType.Touch) then
                local v125 = p124.Position - u121

                u112.Position = UDim2.new(u122.X.Scale, u122.X.Offset + v125.X, u122.Y.Scale, u122.Y.Offset + v125.Y)
            end
        end)
    end
end
local function u133(p127)
    local v128, v129, v130 = ipairs(p127)
    local v131 = 0

    while true do
        local v132

        v130, v132 = v128(v129, v130)

        if v130 == nil then
            break
        end

        v131 = v131 + v132
    end

    return v131 / #p127
end
local function u141()
    u126()

    local u134 = tick()

    _RunService2.RenderStepped:Connect(function()
        if u112 and (u113 and u116 <= tick() - u134) then
            local v135 = math.floor(1 / _RunService2.RenderStepped:Wait())

            table.insert(u114, v135)

            if u117 < #u114 then
                table.remove(u114, 1)
            end

            local v136 = math.floor(u133(u114))
            local v137 = math.floor(_Stats.Network.ServerStatsItem['Data Ping']:GetValue())

            table.insert(u115, v137)

            if u117 < #u115 then
                table.remove(u115, 1)
            end

            local v138 = math.floor(u133(u115))
            local _FPSLabel = u112:FindFirstChild('FPSLabel')
            local _PingLabel = u112:FindFirstChild('PingLabel')

            if _FPSLabel then
                _FPSLabel.Text = 'FPS: ' .. tostring(v136)
            end
            if _PingLabel then
                _PingLabel.Text = 'Ping: ' .. tostring(v138) .. ' ms'
            end

            u134 = tick()
        end
    end)
end
local function u142()
    if u112 then
        u112:Destroy()

        u112 = nil
    end
end

v5:AddToggle({
    Title = 'Monitorear FPS y Ping',
    CurrentValue = true,
    Callback = function(p143)
        u113 = p143

        if p143 then
            u141()
        else
            u142()
        end
    end,
})

local _VirtualUser = game:GetService('VirtualUser')

local function u145()
    game:GetService('Players').LocalPlayer.Idled:Connect(function()
        _VirtualUser:CaptureController()
        _VirtualUser:ClickButton2(Vector2.new())
        print('Anti-AFK activado: evitando inactividad.')
    end)
end

v5:AddToggle({
    Title = 'Bypass Fish Radar',
    Default = false,
    Callback = function(p146)
        local v147, v148, v149 = pairs(game:GetService('CollectionService'):GetTagged('radarTag'))

        while true do
            local v150

            v149, v150 = v147(v148, v149)

            if v149 == nil then
                break
            end
            if v150:IsA('BillboardGui') or v150:IsA('SurfaceGui') then
                v150.Enabled = p146
            end
        end

        print('Bypass Fish Radar: ' .. tostring(p146))
    end,
})
v5:AddToggle({
    Title = 'Remover Niebla',
    Default = false,
    Callback = function(p151)
        local _Lighting = game:GetService('Lighting')

        if p151 then
            if _Lighting:FindFirstChild('Sky') then
                _Lighting:FindFirstChild('Sky').Parent = _Lighting.bloom
            end
        elseif _Lighting.bloom:FindFirstChild('Sky') then
            _Lighting.bloom:FindFirstChild('Sky').Parent = _Lighting
        end

        print('Remove Fog: ' .. tostring(p151))
    end,
})
v5:AddToggle({
    Title = 'Forzar hora a Dia',
    Default = false,
    Callback = function(p153)
        if p153 then
            DayOnlyLoop = game:GetService('RunService').Heartbeat:Connect(function()
                game:GetService('Lighting').TimeOfDay = '12:00:00'
            end)
        elseif DayOnlyLoop then
            DayOnlyLoop:Disconnect()

            DayOnlyLoop = nil
        end

        print('Day Only: ' .. tostring(p153))
    end,
})
v5:AddButton({
    Title = 'Anti AFK',
    Callback = function()
        u145()
        print('Anti-AFK activado.')
    end,
})
v5:AddButton({
    Title = 'Reinicio forzado (Muerte)',
    Callback = function()
        game:GetService('ReplicatedStorage').events.drown:FireServer(0)
        print('Reinicio forzado (Muerte)')
    end,
})
v5:AddButton({
    Title = 'Salto a servidor casi vac\u{ed}o',
    Callback = function()
        local _HttpService = game:GetService('HttpService')
        local _TeleportService = game:GetService('TeleportService')
        local u156 = 'https://games.roblox.com/v1/games/'
        local _PlaceId = game.PlaceId;

        (function()
            local v158 = {}
            local v159 = _HttpService:JSONDecode(request({
                Url = string.format('%s%d/servers/Public?sortOrder=Asc&limit=100&excludeFullGames=true', u156, _PlaceId),
            }).Body)

            if v159 and v159.data then
                local v160, v161, v162 = ipairs(v159.data)

                while true do
                    local v163

                    v162, v163 = v160(v161, v162)

                    if v162 == nil then
                        break
                    end
                    if type(v163) == 'table' and (tonumber(v163.playing) <= 1 and v163.id ~= game.JobId) then
                        table.insert(v158, v163.id)
                    end
                end
            end
            if #v158 <= 77 then
                print('No se encontr\u{f3} un servidor vac\u{ed}o o casi vac\u{ed}o.')
            else
                print('Saltando a un servidor vac\u{ed}o o casi vac\u{ed}o...')
                _TeleportService:TeleportToPlaceInstance(_PlaceId, v158[77], game.Players.LocalPlayer)
            end
        end)()
    end,
})

local v164 = v4:AddTab({
    Title = 'Islas Teleports',
    Icon = 'rbxassetid://10734950020',
})
local u165 = {
    ['Isla Altar de los Guardianes'] = CFrame.new(1296.320068359375, -798.5519409179688, -298.93817138671875),
    ['Isla Arco'] = CFrame.new(998.966796875, 136.6849365234375, -1237.1434326171875),
    ['Isla del Abedul'] = CFrame.new(1742.3203125, 148.25787353515625, -2502.23779296875),
    ['Isla Piscina Salada'] = CFrame.new(-1794.10596, -135.849701, -3302.92358),
    ['Isla Profundidades Desoladas'] = CFrame.new(-1510.88672, -227.695053, -2852.90674),
    ['Isla Tienda de las Profundidades'] = CFrame.new(-979.196411, -237.910156, -2699.87207),
    ['Isla Casa del Moderador'] = CFrame.new(-30.205902099609375, -244.40594482421875, 204.0529022216797),
    ['Isla Moosewood'] = CFrame.new(383.10113525390625, 141.2406005859375, 243.93385314941406),
    ['Isla Pantano Mushgrove'] = CFrame.new(2501.48583984375, 137.7583236694336, -720.699462890625),
    ['Isla Bah\u{ed}a Roslit'] = CFrame.new(-1476.511474609375, 140.16842651367188, 671.685302734375),
    ['Isla Nevosa'] = CFrame.new(2648.67578125, 149.06605529785156, 2521.29736328125),
    ['Isla Pico del Cosechador'] = CFrame.new(-1254.800537109375, 143.88555908203125, 1554.2021484375),
    ['Isla Estatua de la Soberan\u{ed}a'] = CFrame.new(72.8836669921875, 148.6964874267578, -1028.4193115234375),
    ['Isla Piedra Solar'] = CFrame.new(-933.259705, 138.143951, -1119.52063),
    ['Isla Terrapin'] = CFrame.new(-143.875244140625, 151.1676025390625, 1909.6070556640625),
    ['Isla Vertigo'] = CFrame.new(-112.007278, -482.901093, 1040.32788),
    ['Isla Volc\u{e1}n Roslit'] = CFrame.new(-1888.52319, 173.847565, 329.238281),
    ['Isla Brine'] = CFrame.new(-1797, -133, -3442),
    ['Isla Ancestral'] = CFrame.new(6058, 205, 281),
    ['Isla Rod Crafting'] = CFrame.new(-3160, -737, 1701),
    ['Isla The Depths'] = CFrame.new(568, -694, 1231),
    ['Isla Forsaken Shores'] = CFrame.new(-2498, 147, 1625),
    ['Isla Wilson'] = CFrame.new(2939, 291, 2567),
    ['Isla Merlin'] = CFrame.new(-932, 225, -987),
    ['Isla Spike'] = CFrame.new(-1255, 148, 1554),
    ['Zona de pesca interior isla expedici\u{f3}n'] = CFrame.new(20028, 903, 5641),
    ['Isla expedici\u{f3}n al norte'] = CFrame.new(19537, 152, 5308),
    ['Kraken Puzzle 1'] = CFrame.new(-4307, -608, 2682),
    ['Kraken Puzzle 2'] = CFrame.new(-3794, -545, 1831),
    ['Kraken Puzzle 3'] = CFrame.new(-4287, -668, 1114),
    ['Kraken Puzzle 4'] = CFrame.new(-4955, -564, 1863),
    ['Kraken Puzzle 5'] = CFrame.new(-4291, -951, 1864),
    ['Kraken Puerta'] = CFrame.new(-4300, -836, 1822),
    Atlantis = CFrame.new(-4150, -573, 1815),
    ['Gran Arrecife'] = CFrame.new(-3564, 170, 534),
}

local function u168(p166)
    local v167 = u165[p166]

    if v167 then
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v167

        print('Teletransportado a: ' .. p166)
    else
        print('Ubicaci\u{f3}n no encontrada o inv\u{e1}lida')
    end
end

local v169, v170, v171 = ipairs({
    'Isla Altar de los Guardianes',
    'Isla Arco',
    'Isla del Abedul',
    'Isla Piscina Salada',
    'Isla Profundidades Desoladas',
    'Isla Tienda de las Profundidades',
    'Isla Casa del Moderador',
    'Isla Moosewood',
    'Isla Pantano Mushgrove',
    'Isla Bah\u{ed}a Roslit',
    'Isla Nevosa',
    'Isla Pico del Cosechador',
    'Isla Estatua de la Soberan\u{ed}a',
    'Isla Piedra Solar',
    'Isla Terrapin',
    'Isla Vertigo',
    'Isla Volc\u{e1}n Roslit',
    'Isla Brine',
    'Isla Ancestral',
    'Isla Rod Crafting',
    'Isla The Depths',
    'Isla Forsaken Shores',
    'Isla Wilson',
    'Isla Merlin',
    'Isla Spike',
    'Zona de pesca interior isla expedici\u{f3}n',
    'Isla expedici\u{f3}n al norte',
    'Kraken Puzzle 1',
    'Kraken Puzzle 2',
    'Kraken Puzzle 3',
    'Kraken Puzzle 4',
    'Kraken Puzzle 5',
    'Kraken Puerta',
    'Atlantis',
    'Gran Arrecife',
})

while true do
    local u172

    v171, u172 = v169(v170, v171)

    if v171 == nil then
        break
    end

    v164:AddButton({
        Title = 'Teletransportarse a ' .. u172,
        Callback = function()
            u168(u172)
        end,
    })
end

local v173 = v4:AddTab({
    Title = 'Objetos Teleports',
    Icon = 'rbxassetid://10734952273',
})

v173:AddDropdown({
    Title = 'Seleccionar Objeto',
    Values = {
        'GPS',
        'Radar de Peces',
        'Equipo de Buceo',
        'Caja de Cebo',
        'Caja de Cebo de Calidad',
        'Jaula de Cangrejos',
        'Tidebreaker',
        'Geoda de Coral',
        'Aletas',
        'Planeador',
        'Concha de Concepci\u{f3}n',
    },
    Multi = false,
    Default = nil,
    Callback = function(p174)
        local v175 = {
            GPS = CFrame.new(515, 151, 285),
            ['Radar de Peces'] = CFrame.new(365, 136, 275),
            ['Equipo de Buceo'] = CFrame.new(370, 136, 250),
            ['Caja de Cebo'] = CFrame.new(384, 137, 334),
            ['Caja de Cebo de Calidad'] = CFrame.new(-174, 144, 1932),
            ['Jaula de Cangrejos'] = CFrame.new(476, 151, 231),
            Tidebreaker = CFrame.new(-1640, -214, -2851),
            ['Geoda de Coral'] = CFrame.new(-1640, -214, -2851),
            Aletas = CFrame.new(-1640, -214, -2851),
            Planeador = CFrame.new(-1640, -214, -2851),
            ['Concha de Concepci\u{f3}n'] = CFrame.new(-1632, -214, -2862),
        }

        if v175[p174] then
            game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v175[p174]

            print('Teletransportado a: ' .. p174)
        else
            warn('Objeto no v\u{e1}lido seleccionado.')
        end
    end,
})
v173:AddDropdown({
    Title = 'Seleccionar Totem',
    Values = {
        'Totem Aurora',
        'Totem Sundial',
        'Totem Windset',
        'Totem Smokescreen',
        'Totem Tempest',
        'Totem de Avalancha',
    },
    Multi = false,
    Default = nil,
    Callback = function(p176)
        local v177 = {
            ['Totem Aurora'] = CFrame.new(-1811, -137, -3282),
            ['Totem Sundial'] = CFrame.new(-1148, 135, -1075),
            ['Totem Windset'] = CFrame.new(2849, 178, 2702),
            ['Totem Smokescreen'] = CFrame.new(2789, 140, -625),
            ['Totem Tempest'] = CFrame.new(35, 133, 1943),
            ['Totem de Avalancha'] = CFrame.new(19710, 487, 6054),
        }

        if v177[p176] then
            game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v177[p176]

            print('Teletransportado al: ' .. p176)
        else
            warn('Totem no v\u{e1}lido seleccionado.')
        end
    end,
})
v173:AddDropdown({
    Title = 'Seleccionar Fragmento',
    Values = {
        'Ancient Fragment',
        'Deep Sea Fragment',
        'Solar Fragment',
        'Earth Fragment',
    },
    Multi = false,
    Default = nil,
    Callback = function(p178)
        local v179 = {
            ['Ancient Fragment'] = CFrame.new(6071.91406, 443.94577, 682.345703),
            ['Deep Sea Fragment'] = CFrame.new(5839.47461, 79.3256454, 384.392517),
            ['Solar Fragment'] = CFrame.new(5802.97705, 135.301514, 404.60788),
            ['Earth Fragment'] = CFrame.new(5968.96582, 272.507874, 848.696899),
        }

        if v179[p178] then
            game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v179[p178]

            print('Teletransportado a: ' .. p178)
        else
            warn('Fragmento no v\u{e1}lido seleccionado.')
        end
    end,
})
v173:AddDropdown({
    Title = 'Compra Tiempo de Suerte',
    Values = {
        '10 minutos - 5k monedas',
        '20 minutos - 10k monedas',
        '30 minutos - 15k monedas',
        '1 hora - 30k monedas',
        '2 horas - 60k monedas',
        '3 horas - 90k monedas',
    },
    Multi = false,
    Default = nil,
    Callback = function(p180)
        local v181 = 5000
        local v182 = ({
            ['10 minutos - 5k monedas'] = 10,
            ['20 minutos - 10k monedas'] = 20,
            ['30 minutos - 15k monedas'] = 30,
            ['1 hora - 30k monedas'] = 60,
            ['2 horas - 60k monedas'] = 120,
            ['3 horas - 90k monedas'] = 180,
        })[p180]

        if v182 then
            local v183 = v182 / 10 * v181 / 1000 .. 'k'

            print('Has seleccionado ' .. v182 .. ' minutos de suerte por un costo total de: ' .. v183 .. ' monedas.')

            game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-930.627136, 223.783569, -988.325378, 0.950611174, 7.35006767e-9, -0.310384303, -2.37664355e-9, 1, 1.64016143e-8, 0.310384303, -1.48538852e-8, 0.950611174)

            wait(2)

            for _ = 1, v182 / 10 do
                game.Workspace.world.npcs.Merlin.Merlin.luck:InvokeServer()
            end

            print('Has comprado ' .. v182 .. ' minutos de suerte por un costo total de: ' .. v183 .. ' monedas.')
        else
            warn('Opci\u{f3}n de tiempo no v\u{e1}lida seleccionada.')
        end
    end,
})
v173:AddDropdown({
    Title = 'Compra Reliquias',
    Values = {
        '1 Reliquia - 11k monedas',
        '2 Reliquias - 22k monedas',
        '3 Reliquias - 33k monedas',
        '4 Reliquias - 44k monedas',
        '5 Reliquias - 55k monedas',
        '6 Reliquias - 66k monedas',
        '7 Reliquias - 77k monedas',
        '8 Reliquias - 88k monedas',
        '9 Reliquias - 99k monedas',
        '10 Reliquias - 110k monedas',
        '11 Reliquias - 121k monedas',
        '12 Reliquias - 132k monedas',
        '13 Reliquias - 143k monedas',
        '14 Reliquias - 154k monedas',
        '15 Reliquias - 165k monedas',
        '16 Reliquias - 176k monedas',
        '17 Reliquias - 187k monedas',
        '18 Reliquias - 198k monedas',
        '19 Reliquias - 209k monedas',
        '20 Reliquias - 220k monedas',
        '21 Reliquias - 231k monedas',
        '22 Reliquias - 242k monedas',
        '23 Reliquias - 253k monedas',
        '24 Reliquias - 264k monedas',
        '25 Reliquias - 275k monedas',
        '26 Reliquias - 286k monedas',
        '27 Reliquias - 297k monedas',
        '28 Reliquias - 308k monedas',
        '29 Reliquias - 319k monedas',
        '30 Reliquias - 330k monedas',
    },
    Multi = false,
    Default = nil,
    Callback = function(p184)
        local v185 = 11000
        local v186 = ({
            ['1 Reliquia - 11k monedas'] = 1,
            ['2 Reliquias - 22k monedas'] = 2,
            ['3 Reliquias - 33k monedas'] = 3,
            ['4 Reliquias - 44k monedas'] = 4,
            ['5 Reliquias - 55k monedas'] = 5,
            ['6 Reliquias - 66k monedas'] = 6,
            ['7 Reliquias - 77k monedas'] = 7,
            ['8 Reliquias - 88k monedas'] = 8,
            ['9 Reliquias - 99k monedas'] = 9,
            ['10 Reliquias - 110k monedas'] = 10,
            ['11 Reliquias - 121k monedas'] = 11,
            ['12 Reliquias - 132k monedas'] = 12,
            ['13 Reliquias - 143k monedas'] = 13,
            ['14 Reliquias - 154k monedas'] = 14,
            ['15 Reliquias - 165k monedas'] = 15,
            ['16 Reliquias - 176k monedas'] = 16,
            ['17 Reliquias - 187k monedas'] = 17,
            ['18 Reliquias - 198k monedas'] = 18,
            ['19 Reliquias - 209k monedas'] = 19,
            ['20 Reliquias - 220k monedas'] = 20,
            ['21 Reliquias - 231k monedas'] = 21,
            ['22 Reliquias - 242k monedas'] = 22,
            ['23 Reliquias - 253k monedas'] = 23,
            ['24 Reliquias - 264k monedas'] = 24,
            ['25 Reliquias - 275k monedas'] = 25,
            ['26 Reliquias - 286k monedas'] = 26,
            ['27 Reliquias - 297k monedas'] = 27,
            ['28 Reliquias - 308k monedas'] = 28,
            ['29 Reliquias - 319k monedas'] = 29,
            ['30 Reliquias - 330k monedas'] = 30,
        })[p184]

        if v186 then
            local v187 = v185 * v186 / 1000 .. 'k'

            print('Has seleccionado ' .. v186 .. ' reliquias. Precio total: ' .. v187 .. ' monedas.')

            game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-930.627136, 223.783569, -988.325378, 0.950611174, 7.35006767e-9, -0.310384303, -2.37664355e-9, 1, 1.64016143e-8, 0.310384303, -1.48538852e-8, 0.950611174)

            wait(2)

            for _ = 1, v186 do
                game.Workspace.world.npcs.Merlin.Merlin.power:InvokeServer()
                wait(0.5)
            end

            print('Has comprado ' .. v186 .. ' reliquias por un costo total de: ' .. v187 .. ' monedas.')
        else
            warn('Opci\u{f3}n no v\u{e1}lida seleccionada.')
        end
    end,
})
v173:AddButton({
    Title = 'Teleport a Jack Marrow',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-2825.10229, 214.454575, 1517.53162, -0.411731094, -6.56982877e-8, 0.911305368, -7.255994210000001e-8, 1, 3.93096613e-8, -0.911305368, -4.99392563e-8, -0.411731094)
    end,
})
v173:AddButton({
    Title = 'Reparar Mapas',
    Callback = function()
        local v188, v189, v190 = pairs(game.Players.LocalPlayer.Backpack:GetChildren())

        while true do
            local u191

            v190, u191 = v188(v189, v190)

            if v190 == nil then
                break
            end

            local _, _ = pcall(function()
                if u191.Name == 'Treasure Map' and u191:IsA('Tool') then
                    game.Players.LocalPlayer.Character:FindFirstChild('Humanoid'):EquipTool(u191)
                    wait(0.1)
                    game.Workspace.world.npcs['Jack Marrow'].treasure.repairmap:InvokeServer()
                    wait(0.5)

                    local v192, v193, v194 = pairs(game:GetService('Workspace').world.chests:GetChildren())

                    while true do
                        local v195

                        v194, v195 = v192(v193, v194)

                        if v194 == nil then
                            break
                        end
                        if string.find(v195.Name, 'TreasureChest') and (v195:IsA('BasePart') and not v195:FindFirstChild('ChestOpen')) then
                            local v196 = v195:FindFirstChild('ProximityPrompt') or v195:WaitForChild('ProximityPrompt', 5)

                            v196.HoldDuration = 0

                            fireproximityprompt(v196, 1)
                        end
                    end

                    wait(0.1)
                end
            end)
        end
    end,
})
v173:AddButton({
    Title = 'Buscar el tesoro, si este lo tienes reparado ',
    Callback = function()
        local v197, v198, v199 = ipairs(workspace:GetDescendants())

        while true do
            local v200

            v199, v200 = v197(v198, v199)

            if v199 == nil then
                break
            end
            if v200:IsA('ProximityPrompt') then
                v200.HoldDuration = 0
            end
        end

        local v201, v202, v203 = pairs(workspace.world.chests:GetDescendants())

        while true do
            local v204

            v203, v204 = v201(v202, v203)

            if v203 == nil then
                break
            end
            if v204:IsA('Part') and v204:FindFirstChild('ChestSetup') then
                game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v204.CFrame

                local v205, v206, v207 = pairs(v204:GetDescendants())

                while true do
                    local v208

                    v207, v208 = v205(v206, v207)

                    if v207 == nil then
                        break
                    end
                    if v208.Name == 'ProximityPrompt' then
                        fireproximityprompt(v208)
                    end
                end

                task.wait(1)
            end
        end

        print('Todos los tesoros han sido recolectados.')
    end,
})

local v209 = v4:AddTab({
    Title = 'Ca\u{f1}as Teleports',
    Icon = 'rbxassetid://10734975692',
})
local u210 = {
    ['Ca\u{f1}a de Entrenamiento'] = CFrame.new(457.693848, 148.357529, 230.414307, 1, 0, 0, 0, 0.975410998, 0.220393807, 0, -0.220393807, 0.975410998),
    ['Ca\u{f1}a de Pl\u{e1}stico'] = CFrame.new(454.425385, 148.169739, 229.172424, 0.951755166, 0.0709736273, -0.298537821, -3.42726707e-7, 0.972884834, 0.231290117, 0.306858391, -0.220131472, 0.925948203),
    ['Ca\u{f1}a Afortunada'] = CFrame.new(446.085999, 148.253006, 222.160004, 0.974526405, -0.22305499, 0.0233404674, 0.196993902, 0.901088715, 0.386306256, -0.107199371, -0.371867687, 0.922075212),
    ['Ca\u{f1}a del Rey'] = CFrame.new(1375.57642, -810.201721, -303.509247, -0.7490201, 0.662445903, -0.0116144121, -0.0837960541, -0.0773290396, 0.993478119, 0.657227278, 0.745108068, 0.113431036),
    ['Ca\u{f1}a Endeble'] = CFrame.new(471.107697, 148.36171, 229.642441, 0.841614008, 0.0774728209, -0.534493923, 0.00678436086, 0.988063335, 0.153898612, 0.540036798, -0.13314943, 0.831042409),
    ['Ca\u{f1}a Nocturna'] = CFrame.new(-141.874237, -515.313538, 1139.04529, 0.161644459, -0.98684907, 0.0000187754631, 0.0000187754631, 0.0000221133232, 1, -0.98684907, -0.161644459, 0.0000221133232),
    ['Ca\u{f1}a R\u{e1}pida'] = CFrame.new(447.183563, 148.225739, 220.187454, 0.981104493, 0.0000126492232, 0.193478703, -0.0522461236, 0.962867677, 0.264870107, -0.186291039, -0.269973755, 0.944674432),
    ['Ca\u{f1}a de Carbono'] = CFrame.new(454.083618, 150.590073, 225.328827, 0.985374212, -0.170404434, 1.4156103100000001e-7, 1.4156103100000001e-7, 1.7285347e-6, 1, -0.170404434, -0.985374212, 1.7285347e-6),
    ['Ca\u{f1}a Larga'] = CFrame.new(485.695038, 171.656326, 145.746109, -0.630167365, -0.776459217, -5.3346157100000005e-6, 5.3346157100000005e-6, -0.0000112056732, 1, -0.776459217, 0.630167365, 0.0000112056732),
    ['Ca\u{f1}a M\u{ed}tica'] = CFrame.new(389.716705, 132.588821, 314.042847, 0, 1, 0, 0, 0, -1, -1, 0, 0),
    ['Ca\u{f1}a de Midas'] = CFrame.new(401.981659, 133.258316, 326.325745, 0.16456604, 0.986365497, 0.00103566051, 0.00017541647, 0.00102066994, -0.999999464, -0.986366034, 0.1645661, -5.00679016e-6),
    ['Ca\u{f1}a del Tridente'] = CFrame.new(-1484.34192, -222.325562, -2194.77002, -0.466092706, -0.536795318, 0.703284025, -0.319611132, 0.843386114, 0.43191275, -0.824988723, -0.0234660208, -0.56466186),
    ['Ca\u{f1}a OF Depths'] = CFrame.new(1704, -903, 1439),
    ['Ca\u{f1}a F\u{e9}nix'] = CFrame.new(5968.96582, 272.507874, 848.696899),
}

local function u213(p211)
    local v212 = u210[p211]

    if v212 then
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v212

        print('Teletransportado a: ' .. p211)
    else
        print('Ubicaci\u{f3}n no encontrada o inv\u{e1}lida')
    end
end

local v214, v215, u216 = pairs(u210)

while true do
    local v217

    u216, v217 = v214(v215, u216)

    if u216 == nil then
        break
    end

    v209:AddButton({
        Title = 'Teletransportarse a ' .. u216,
        Callback = function()
            u213(u216)
        end,
    })
end

local _afk = game:GetService('ReplicatedStorage'):WaitForChild('events'):FindFirstChild('afk')

if _afk then
    _afk:Destroy()
    print("RemoteEvent 'afk' eliminado exitosamente.")
else
    print("RemoteEvent 'afk' no encontrado.")
end

local v219 = v4:AddTab({
    Title = 'Cr\u{e9}ditos',
    Icon = 'rbxassetid://10723406480',
})

v219:AddBlock('Informaci\u{f3}n del Script')
v219:AddParagraph({
    Title = 'Creado por Vixx77',
    Description = 'Gracias por usar este script. \u{a1}Espero que te sea \u{fa}til!',
})
v219:AddBlock('Enlaces \u{da}tiles')
v219:AddButton({
    Title = 'Copiar Discord',
    Callback = function()
        setclipboard('https://discord.gg/TZAatp38qX')
        print('Enlace de Discord copiado al portapapeles')
        game:GetService('StarterGui'):SetCore('SendNotification', {
            Title = 'Cr\u{e9}ditos',
            Text = 'Enlace de Discord copiado al portapapeles.',
            Duration = 5,
        })
    end,
})
v219:AddButton({
    Title = 'Copiar YouTube',
    Callback = function()
        setclipboard('https://www.youtube.com/@Vixx77')
        print('Enlace de YouTube copiado al portapapeles')
        game:GetService('StarterGui'):SetCore('SendNotification', {
            Title = 'Cr\u{e9}ditos',
            Text = 'Enlace de YouTube copiado al portapapeles.',
            Duration = 5,
        })
    end,
})
v219:AddBlock('Uso del script')
v219:AddParagraph({
    Title = '\u{fffd}Para qu\u{e9} fue hecho este script?',
    Description = 'Este script cuenta con un sistema de farmeo autonomo.',
})
v219:AddBlock('Agradecimiento')
v219:AddParagraph({
    Title = '\u{fffd}Gracias!',
    Description = 'Si te gusta este script, no olvides suscribirte a mi canal de Youtube',
})
v219:AddParagraph({
    Title = 'Quedas invitado especialmente por vixx77 a nuestro discord',
})
