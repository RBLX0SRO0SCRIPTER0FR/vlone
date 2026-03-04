
local _Players = game:GetService('Players')
local _CoreGui = game:GetService('CoreGui')
local _RunService = game:GetService('RunService')
local _UserInputService = game:GetService('UserInputService')
local _Debris = game:GetService('Debris')
local _Workspace = game:GetService('Workspace')

game:GetService('StarterGui')

local _LocalPlayer = _Players.LocalPlayer
local _ScreenGui = Instance.new('ScreenGui')

_ScreenGui.Name = 'BetaZ.lol'
_ScreenGui.ResetOnSpawn = false
_ScreenGui.Parent = _CoreGui

local _Frame = Instance.new('Frame')

_Frame.Size = UDim2.new(0, 400, 0, 400)
_Frame.Position = UDim2.new(0.5, -200, 0.5, -200)
_Frame.BackgroundColor3 = Color3.fromRGB(212, 175, 55)
_Frame.BorderSizePixel = 0
_Frame.Visible = false
_Frame.Parent = _ScreenGui

local _UIStroke = Instance.new('UIStroke')

_UIStroke.Thickness = 4
_UIStroke.Color = Color3.fromRGB(0, 0, 0)
_UIStroke.Parent = _Frame

local _TextLabel = Instance.new('TextLabel')

_TextLabel.Size = UDim2.new(1, 0, 0, 50)
_TextLabel.BackgroundTransparency = 1
_TextLabel.Text = 'BetaZ.lol'
_TextLabel.TextColor3 = Color3.fromRGB(0, 0, 0)
_TextLabel.Font = Enum.Font.SourceSansBold
_TextLabel.TextSize = 28
_TextLabel.Parent = _Frame

local _ScrollingFrame = Instance.new('ScrollingFrame')

_ScrollingFrame.Size = UDim2.new(1, -20, 1, -60)
_ScrollingFrame.Position = UDim2.new(0, 10, 0, 50)
_ScrollingFrame.BackgroundTransparency = 1
_ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
_ScrollingFrame.ScrollBarThickness = 8
_ScrollingFrame.Parent = _Frame

local _UIListLayout = Instance.new('UIListLayout')

_UIListLayout.Padding = UDim.new(0, 10)
_UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
_UIListLayout.Parent = _ScrollingFrame

local u14 = {
    Hitbox = game:HttpGet('https://raw.githubusercontent.com/Vcsk/RobloxScripts/main/HitboxExpander.lua'),
    InfiniteYield = game:HttpGet('https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source'),
    SecretHub = game:HttpGet('https://raw.githubusercontent.com/KingDarkness001/TDB-E/refs/heads/main/TDB1.'),
}

local function v18(p15, p16)
    local _TextButton = Instance.new('TextButton')

    _TextButton.Size = UDim2.new(1, 0, 0, 45)
    _TextButton.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    _TextButton.TextColor3 = Color3.fromRGB(212, 175, 55)
    _TextButton.Font = Enum.Font.SourceSansBold
    _TextButton.TextSize = 22
    _TextButton.Text = p15
    _TextButton.Parent = _ScrollingFrame

    _TextButton.MouseEnter:Connect(function()
        _TextButton.BackgroundColor3 = Color3.fromRGB(50, 0, 30)
    end)
    _TextButton.MouseLeave:Connect(function()
        _TextButton.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    end)
    _TextButton.MouseButton1Click:Connect(function()
        _TextButton.BackgroundColor3 = Color3.fromRGB(80, 0, 50)

        task.wait(0.1)

        _TextButton.BackgroundColor3 = Color3.fromRGB(0, 0, 0)

        if type(p16) ~= 'string' then
            if type(p16) == 'function' then
                p16()
            end
        elseif u14[p16] then
            loadstring(u14[p16])()
        end
    end)

    _ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, _UIListLayout.AbsoluteContentSize.Y + 10)
end
local function u19()
    return (_LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart')
end
local function u21()
    local _VirtualInputManager = game:GetService('VirtualInputManager')

    pcall(function()
        _VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.Backspace, false, game)
        task.wait(0.05)
        _VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.Backspace, false, game)
    end)
end
local function v30()
    local function u27()
        local u22 = u19()
        local u23 = 30
        local u24 = 0.3
        local u25 = tick()
        local u26 = nil

        u26 = _RunService.Heartbeat:Connect(function()
            if tick() - u25 >= u24 then
                u26:Disconnect()
            else
                u22.Velocity = u22.CFrame.LookVector * u23
            end
        end)
    end

    _UserInputService.InputBegan:Connect(function(p28, p29)
        if not p29 then
            if p28.KeyCode == Enum.KeyCode.Z then
                u27()
            end
        end
    end)
end
local function v39()
    local function u34(p31)
        local _HumanoidRootPart = p31:FindFirstChild('HumanoidRootPart')

        if _HumanoidRootPart then
            local v33 = _LocalPlayer:WaitForChild('Backpack'):FindFirstChild('Throwing Knife') or p31:FindFirstChild('Throwing Knife')

            if v33 then
                v33.Parent = p31
            end

            _HumanoidRootPart.Velocity = _HumanoidRootPart.CFrame.RightVector * 84 + Vector3.new(0, 888, 0)

            task.delay(0.05, function()
                _HumanoidRootPart.Velocity = _HumanoidRootPart.CFrame.RightVector * 300 + Vector3.new(0, -444, 0)
            end)
            u21()
        end
    end
    local function v38(p35)
        _UserInputService.InputBegan:Connect(function(p36, p37)
            if not p37 then
                if p36.KeyCode == Enum.KeyCode.G then
                    u34(p35)
                end
            end
        end)
    end

    _LocalPlayer.CharacterAdded:Connect(v38)

    if _LocalPlayer.Character then
        v38(_LocalPlayer.Character)
    end
end
local function v49()
    local function u44(p40)
        local _HumanoidRootPart2 = p40:FindFirstChild('HumanoidRootPart')

        if _HumanoidRootPart2 then
            local v42 = _LocalPlayer:WaitForChild('Backpack'):FindFirstChild('Grenade 2') or p40:FindFirstChild('Grenade 2')

            if v42 and not p40:FindFirstChild(v42.Name) then
                v42.Parent = p40
            end

            local _BodyVelocity = Instance.new('BodyVelocity')

            _BodyVelocity.MaxForce = Vector3.new(100000, 100000, 100000)
            _BodyVelocity.Velocity = _HumanoidRootPart2.CFrame.RightVector * 130 + Vector3.new(0, 55, 0)
            _BodyVelocity.Name = 'WallGlideBV'
            _BodyVelocity.Parent = _HumanoidRootPart2

            _Debris:AddItem(_BodyVelocity, 0.06)
            u21()
        end
    end
    local function v48(p45)
        _UserInputService.InputBegan:Connect(function(p46, p47)
            if not p47 then
                if p46.KeyCode == Enum.KeyCode.H then
                    u44(p45)
                end
            end
        end)
    end

    _LocalPlayer.CharacterAdded:Connect(v48)

    if _LocalPlayer.Character then
        v48(_LocalPlayer.Character)
    end
end

local u50 = nil

local function v51()
    if u50 then
        u50:Destroy()
    end

    u50 = Instance.new('Part')
    u50.Size = Vector3.new(999999, 1, 999999)
    u50.Position = Vector3.new(0, -499, 0)
    u50.Anchored = true
    u50.CanCollide = true
    u50.Transparency = 1
    u50.Name = 'AntiVoidFloor'
    u50.Parent = _Workspace
end

_UserInputService.InputBegan:Connect(function(p52, p53)
    if not p53 then
        if p52.KeyCode == Enum.KeyCode.P and u50 then
            u19().CFrame = CFrame.new(u50.Position + Vector3.new(0, 5, 0))
        end
    end
end)

local u54 = false
local u55 = 105

(function()
    local function u61(p56)
        if u54 then
            local _HumanoidRootPart3 = p56:FindFirstChild('HumanoidRootPart')
            local _Humanoid = p56:FindFirstChildOfClass('Humanoid')

            if _HumanoidRootPart3 and _Humanoid then
                local _MoveDirection = _Humanoid.MoveDirection
                local _BodyVelocity2 = Instance.new('BodyVelocity')

                if _MoveDirection.Magnitude <= 0 then
                    _BodyVelocity2.Velocity = _HumanoidRootPart3.CFrame.LookVector * u55
                else
                    _BodyVelocity2.Velocity = _MoveDirection.Unit * u55
                end

                _BodyVelocity2.MaxForce = Vector3.new(100000, 0, 100000)
                _BodyVelocity2.Name = 'DashBoostBV'
                _BodyVelocity2.Parent = _HumanoidRootPart3

                _Debris:AddItem(_BodyVelocity2, 0.2)
            end
        end
    end
    local function v64(p62)
        p62:WaitForChild('HumanoidRootPart').ChildAdded:Connect(function(p63)
            if (p63:IsA('BodyVelocity') or p63:IsA('LinearVelocity')) and (p63.Name ~= 'WallGlideBV' and p63.Name ~= 'DashBoostBV') then
                u61(p62)
            end
        end)
    end

    if _LocalPlayer.Character then
        v64(_LocalPlayer.Character)
    end

    _LocalPlayer.CharacterAdded:Connect(v64)
end)()

local function v71()
    local function v70(p65)
        _UserInputService.InputBegan:Connect(function(p66, p67)
            if not p67 then
                local v68 = p66.KeyCode == Enum.KeyCode.V and p65:FindFirstChild('HumanoidRootPart')

                if v68 then
                    v68.Velocity = Vector3.new(v68.Velocity.X, 200, v68.Velocity.Z)

                    local v69 = _LocalPlayer:WaitForChild('Backpack'):FindFirstChild('Throwing Knife') or p65:FindFirstChild('Throwing Knife')

                    if v69 then
                        v69.Parent = p65
                    end
                end
            end
        end)
    end

    if _LocalPlayer.Character then
        v70(_LocalPlayer.Character)
    end

    _LocalPlayer.CharacterAdded:Connect(v70)
end

local u72 = false

local function u75(p73)
    local v74 = not _LocalPlayer:WaitForChild('Backpack'):FindFirstChild(p73) and _LocalPlayer.Character

    if v74 then
        v74 = _LocalPlayer.Character:FindFirstChild(p73)
    end
    if not v74 then
        return nil
    end

    v74.Parent = _LocalPlayer.Character

    return v74
end
local function u77()
    local _Character = _LocalPlayer.Character

    if _Character then
        _Character = _LocalPlayer.Character:FindFirstChild('Humanoid')
    end
    if _Character then
        _Character:ChangeState(Enum.HumanoidStateType.Jumping)
    end
end
local function u82(p78)
    local v79 = u75(p78)

    if v79 and v79:IsA('Tool') then
        local _BindableEvent = Instance.new('BindableEvent')
        local u81 = nil

        u81 = v79.Activated:Connect(function()
            u77()
            u81:Disconnect()
            _BindableEvent:Fire()
        end)

        v79:Activate()
        _BindableEvent.Event:Wait()
    end
end
local function u83()
    u82('C4')
    u82('Grenade')
end

_UserInputService.InputBegan:Connect(function(p84, p85)
    if not p85 then
        if p84.KeyCode == Enum.KeyCode.C and u72 then
            task.spawn(u83)
        end
    end
end)
v18('Speed', v30)
v18('Fake FFlag Knife', v39)
v18('Fake FFlag G2', v49)
v18('Super Dash', function()
    u54 = not u54

    print('Dash Boost:', u54 and 'ON' or 'OFF')
end)
v18('Aimlock', function()
    loadstring(game:HttpGet('https://pastebin.com/raw/Z36uhJc2'))()
end)
v18('Hitbox', 'Hitbox')
v18('Infinite Yield', 'InfiniteYield')
v18('Secret Hub', 'SecretHub')
v18('Tp Void', v51)
v18('Super Jump (V)', v71)
v18('Fake Triple/Double', function()
    u72 = not u72

    print('Fake Triple/Double:', u72 and 'ON' or 'OFF')
end)
v18('Decapited Player', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/Tekaicrw/Decapited-Player/76cafbb95979897a3f66a4d2b898bff19e137e6f/Decapited%20Player'))()
end)
v18('Free Gamepass', function()
    loadstring(game:HttpGet('https://pastebin.com/raw/EArR0quA'))()
end)

local u86 = 73
local u87 = {
    139,
    174,
    189,
    170,
    163,
    119,
    181,
    184,
    181,
}

local function u93(p88, p89)
    local v90 = {}

    for v91 = 1, #p88 do
        local v92 = p88[v91] - p89

        if v92 < 0 then
            v92 = v92 % 256
        end

        table.insert(v90, string.char(v92))
    end

    return table.concat(v90)
end

local u94 = false
local u95 = nil

_UserInputService.InputBegan:Connect(function(p96, p97)
    if not p97 then
        if u94 and p96.KeyCode == Enum.KeyCode.L then
            _Frame.Visible = not _Frame.Visible
        end
    end
end)

local u98 = false
local u99 = nil
local u100 = nil

_Frame.InputBegan:Connect(function(p101)
    if p101.UserInputType == Enum.UserInputType.MouseButton1 then
        u98 = true
        u99 = p101.Position
        u100 = _Frame.Position

        p101.Changed:Connect(function()
            if p101.UserInputState == Enum.UserInputState.End then
                u98 = false
            end
        end)
    end
end)
_UserInputService.InputChanged:Connect(function(p102)
    if u98 and p102.UserInputType == Enum.UserInputType.MouseMovement then
        local v103 = p102.Position - u99

        _Frame.Position = UDim2.new(u100.X.Scale, u100.X.Offset + v103.X, u100.Y.Scale, u100.Y.Offset + v103.Y)
    end
end)

local _Frame2 = Instance.new('Frame')

_Frame2.Size = UDim2.new(0, 400, 0, 200)
_Frame2.Position = UDim2.new(0.5, -200, 0.5, -100)
_Frame2.BackgroundColor3 = Color3.fromRGB(50, 0, 50)
_Frame2.BorderSizePixel = 0
_Frame2.Parent = _ScreenGui

local _TextLabel2 = Instance.new('TextLabel')

_TextLabel2.Size = UDim2.new(1, 0, 0, 50)
_TextLabel2.Position = UDim2.new(0, 0, 0, 10)
_TextLabel2.BackgroundTransparency = 1
_TextLabel2.TextColor3 = Color3.fromRGB(212, 175, 55)
_TextLabel2.Font = Enum.Font.SourceSansBold
_TextLabel2.TextSize = 24
_TextLabel2.Text = '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Insira a Senha \u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}'
_TextLabel2.Parent = _Frame2

local _TextBox = Instance.new('TextBox')

_TextBox.Size = UDim2.new(0, 300, 0, 50)
_TextBox.Position = UDim2.new(0.5, -150, 0.5, -25)
_TextBox.PlaceholderText = 'Digite a senha'
_TextBox.Text = ''
_TextBox.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextBox.BackgroundColor3 = Color3.fromRGB(80, 0, 80)
_TextBox.Font = Enum.Font.SourceSansBold
_TextBox.TextSize = 24
_TextBox.ClearTextOnFocus = true
_TextBox.Parent = _Frame2

local _TextButton2 = Instance.new('TextButton')

_TextButton2.Size = UDim2.new(0, 300, 0, 50)
_TextButton2.Position = UDim2.new(0.5, -150, 0.5, 40)
_TextButton2.Text = 'Entrar'
_TextButton2.Font = Enum.Font.SourceSansBold
_TextButton2.TextSize = 24
_TextButton2.BackgroundColor3 = Color3.fromRGB(212, 175, 55)
_TextButton2.TextColor3 = Color3.fromRGB(0, 0, 0)
_TextButton2.Parent = _Frame2

_TextButton2.MouseButton1Click:Connect(function()
    u95 = u93(u87, u86)

    if _TextBox.Text ~= u95 then
        _TextBox.Text = ''
        _TextBox.PlaceholderText = 'Senha incorreta!'
        u95 = nil
    else
        u94 = true

        _Frame2:Destroy()

        _Frame.Visible = true
        u95 = nil
    end
end)

_Frame.Visible = false

v18('LoopKill Revolver', function()
    loadstring('\r\n        local Players = game:GetService("Players")\r\n        local StarterGui = game:GetService("StarterGui")\r\n        local UserInputService = game:GetService("UserInputService")\r\n        local RunService = game:GetService("RunService")\r\n\r\n        local LocalPlayer = Players.LocalPlayer\r\n        local Character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()\r\n        local isCooldown = false\r\n        local painelAberto = true\r\n        local pararAtaque = false\r\n        local cooldown = 0.6\r\n\r\n        local function getCharacter()\r\n            return LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()\r\n        end\r\n\r\n        LocalPlayer.CharacterAdded:Connect(function(char)\r\n            Character = char\r\n        end)\r\n\r\n        local function getPlayerByUsername(username)\r\n            for _, player in pairs(Players:GetPlayers()) do\r\n                if player.Name:lower() == username:lower() then\r\n                    return player\r\n                end\r\n            end\r\n            return nil\r\n        end\r\n\r\n        local function iniciarAtaque(nomeAlvo)\r\n    task.spawn(function()\r\n        while not pararAtaque do  -- loop continua s\u{f3} enquanto n\u{e3}o pedir para parar\r\n            local char = getCharacter()\r\n            local jogadorAlvo = getPlayerByUsername(nomeAlvo)\r\n            if not jogadorAlvo or not jogadorAlvo.Character then\r\n                task.wait(1)\r\n            else\r\n                local HumanoidAlvo = jogadorAlvo.Character:FindFirstChild("Humanoid")\r\n                local ferramenta = char:FindFirstChild("Kawaii Revolver") or LocalPlayer.Backpack:FindFirstChild("Kawaii Revolver")\r\n                local damageRemote = ferramenta and ferramenta:FindFirstChild("DamageRemote")\r\n                if ferramenta and damageRemote and HumanoidAlvo and HumanoidAlvo.Health > 0 then\r\n                    if not isCooldown then\r\n                        isCooldown = true\r\n                        ferramenta.Parent = char\r\n                        damageRemote:FireServer(HumanoidAlvo)\r\n                        ferramenta.Parent = LocalPlayer.Backpack\r\n                        task.wait(cooldown)\r\n                        isCooldown = false\r\n                    end\r\n                else\r\n                    task.wait(0.5)\r\n                end\r\n            end\r\n            task.wait()\r\n        end\r\n    end)\r\nend\r\n\r\n\r\n        local function criarUI()\r\n            local ScreenGui = Instance.new("ScreenGui")\r\n            ScreenGui.Name = "LoopkillPanel"\r\n            ScreenGui.ResetOnSpawn = false\r\n            ScreenGui.Parent = game.CoreGui\r\n\r\n            local Frame = Instance.new("Frame")\r\n            Frame.Size = UDim2.new(0, 240, 0, 140)\r\n            Frame.Position = UDim2.new(0.5, -120, 0.5, -70)\r\n            Frame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)\r\n            Frame.BorderSizePixel = 0\r\n            Frame.Visible = painelAberto\r\n            Frame.Parent = ScreenGui\r\n\r\n            local UICorner = Instance.new("UICorner", Frame)\r\n            UICorner.CornerRadius = UDim.new(0, 10)\r\n\r\n            local Titulo = Instance.new("TextLabel")\r\n            Titulo.Text = "Loopkill Revolver"\r\n            Titulo.Size = UDim2.new(1, 0, 0, 35)\r\n            Titulo.BackgroundTransparency = 1\r\n            Titulo.TextColor3 = Color3.fromRGB(255, 255, 255)\r\n            Titulo.Font = Enum.Font.GothamBold\r\n            Titulo.TextScaled = true\r\n            Titulo.Parent = Frame\r\n\r\n            local NomeBox = Instance.new("TextBox")\r\n            NomeBox.Size = UDim2.new(1, -40, 0, 30)\r\n            NomeBox.Position = UDim2.new(0, 20, 0, 50)\r\n            NomeBox.BackgroundColor3 = Color3.fromRGB(40, 40, 40)\r\n            NomeBox.TextColor3 = Color3.fromRGB(255, 255, 255)\r\n            NomeBox.Font = Enum.Font.Gotham\r\n            NomeBox.TextSize = 16\r\n            NomeBox.ClearTextOnFocus = false\r\n            NomeBox.PlaceholderText = "Digite o nome do jogador"\r\n            NomeBox.Text = ""\r\n            NomeBox.Parent = Frame\r\n            Instance.new("UICorner", NomeBox).CornerRadius = UDim.new(0, 8)\r\n\r\n            local Botao = Instance.new("TextButton")\r\n            Botao.Text = "Iniciar"\r\n            Botao.Size = UDim2.new(1, -40, 0, 30)\r\n            Botao.Position = UDim2.new(0, 20, 0, 95)\r\n            Botao.BackgroundColor3 = Color3.fromRGB(60, 120, 255)\r\n            Botao.TextColor3 = Color3.fromRGB(255, 255, 255)\r\n            Botao.Font = Enum.Font.GothamBold\r\n            Botao.TextSize = 18\r\n            Botao.Parent = Frame\r\n            Instance.new("UICorner", Botao).CornerRadius = UDim.new(0, 8)\r\n\r\n            Botao.MouseButton1Click:Connect(function()\r\n                if Botao.Text == "Iniciar" then\r\n                    if NomeBox.Text ~= "" then\r\n                        pararAtaque = false\r\n                        Botao.Text = "Parar"\r\n                        iniciarAtaque(NomeBox.Text)\r\n                    else\r\n                        StarterGui:SetCore("SendNotification",{Title="Erro",Text="Digite o nome do jogador!",Duration=2})\r\n                    end\r\n                else\r\n                    pararAtaque = true\r\n                    Botao.Text = "Iniciar"\r\n                end\r\n            end)\r\n\r\n            UserInputService.InputBegan:Connect(function(input, gameProcessed)\r\n                if not gameProcessed and input.KeyCode == Enum.KeyCode.K then\r\n                    painelAberto = not painelAberto\r\n                    Frame.Visible = painelAberto\r\n                end\r\n            end)\r\n        end\r\n\r\n        criarUI()\r\n    ')()
end)
