
local _StarterGui = game:GetService('StarterGui')
local v2 = _StarterGui

_StarterGui.SetCore(v2, 'SendNotification', {
    Title = 'Sor_UmPlayer Hub',
    Text = 'Bem-vindo, jogador!',
    Duration = 5,
})

local v3 = loadstring(game:HttpGet('https://github.com/Footagesus/WindUI/releases/latest/download/main.lua'))():CreateWindow({
    Title = '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Sor_UmPlayer HUB \u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}',
    Icon = 'Hi',
    Author = 'made by Sor_Gostoso',
    Folder = 'CloudHub',
    Size = UDim2.fromOffset(460, 260),
    Transparent = true,
    Theme = 'Dark',
    Resizable = true,
    SideBarWidth = 200,
    Background = '',
    BackgroundImageTransparency = 0.42,
    HideSearchBar = true,
    ScrollBarEnabled = false,
})
local _Players = game:GetService('Players')
local _RunService = game:GetService('RunService')
local _Workspace = game:GetService('Workspace')
local _LocalPlayer = _Players.LocalPlayer
local _CurrentCamera = _Workspace.CurrentCamera
local _UserInputService = game:GetService('UserInputService')
local u10 = 150
local u11 = Vector3.new(0, 0.25, 0)
local u12 = Vector3.new(0, -1, 0)
local v13 = v3:Tab({
    Title = 'AIMBOT',
    Icon = '',
    Locked = false,
})

local function u25()
    if not (_LocalPlayer.Character and _LocalPlayer.Character:FindFirstChild('HumanoidRootPart')) then
        return nil
    end

    local _Position = _LocalPlayer.Character.HumanoidRootPart.Position
    local v15 = u10
    local v16 = _Players
    local v17, v18, v19 = ipairs(v16:GetPlayers())
    local v20 = nil

    while true do
        local v21

        v19, v21 = v17(v18, v19)

        if v19 == nil then
            break
        end
        if v21 ~= _LocalPlayer and v21.Character then
            local _Humanoid = v21.Character:FindFirstChildOfClass('Humanoid')

            if _Humanoid and _Humanoid.Health > 0.1 then
                local _Head = v21.Character:FindFirstChild('Head')

                if _Head then
                    local _Magnitude = (_Head.Position - _Position).Magnitude

                    if _Magnitude < v15 then
                        v20 = _Head
                        v15 = _Magnitude
                    end
                end
            end
        end
    end

    return v20
end
local function u37()
    if not (_LocalPlayer.Character and _LocalPlayer.Character:FindFirstChild('HumanoidRootPart')) then
        return nil
    end

    local _Position2 = _LocalPlayer.Character.HumanoidRootPart.Position
    local v27 = u10
    local v28 = _Workspace
    local v29, v30, v31 = ipairs(v28:GetDescendants())
    local v32 = nil

    while true do
        local v33

        v31, v33 = v29(v30, v31)

        if v31 == nil then
            break
        end
        if v33:IsA('Model') and v33:FindFirstChildOfClass('Humanoid') and not _Players:GetPlayerFromCharacter(v33) then
            local _Humanoid2 = v33:FindFirstChildOfClass('Humanoid')

            if _Humanoid2 and _Humanoid2.Health > 0.1 then
                local v35 = v33:FindFirstChild('Head') or v33:FindFirstChild('HumanoidRootPart')

                if v35 then
                    local _Magnitude2 = (v35.Position - _Position2).Magnitude

                    if _Magnitude2 < v27 then
                        v32 = v33
                        v27 = _Magnitude2
                    end
                end
            end
        end
    end

    return v32
end

local u38 = false
local u39 = false
local u40 = false
local u41 = false

v13:Toggle({
    Title = '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Aimbot Player (Cabe\u{e7}a)',
    Callback = function(p42)
        u38 = p42
    end,
})
v13:Toggle({
    Title = '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Aimbot Player (Torso)',
    Callback = function(p43)
        u39 = p43
    end,
})
v13:Toggle({
    Title = '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Aimbot NPC (Cabe\u{e7}a)',
    Callback = function(p44)
        u40 = p44
    end,
})
v13:Toggle({
    Title = '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Aimbot NPC (Torso)',
    Callback = function(p45)
        u41 = p45
    end,
})

local u46 = false
local u47 = nil
local u48 = nil

v13:Toggle({
    Title = '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Aimbot Fixo (Player)',
    Desc = 'Trava em 1 player at\u{e9} desligar',
    Callback = function(p49)
        u46 = p49

        if p49 then
            local v50 = u25()
            local v51 = v50 and v50.Parent and _Players:GetPlayerFromCharacter(v50.Parent)

            if v51 then
                u47 = v51
                u48 = v50.Position

                _StarterGui:SetCore('SendNotification', {
                    Title = '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Travado',
                    Text = 'Mirando em ' .. v51.Name,
                    Duration = 3,
                })
            end
        else
            u47 = nil
            u48 = nil
        end
    end,
})
_RunService.RenderStepped:Connect(function()
    local v52 = u38 and u25()

    if v52 then
        _CurrentCamera.CFrame = CFrame.new(_CurrentCamera.CFrame.Position, v52.Position + u11)
    end
    if u39 then
        local v53 = u25()
        local v54 = v53 and v53.Parent and (v53.Parent:FindFirstChild('Torso') or v53.Parent:FindFirstChild('UpperTorso'))

        if v54 then
            _CurrentCamera.CFrame = CFrame.new(_CurrentCamera.CFrame.Position, v54.Position + u12)
        end
    end

    local v55 = u40 and u37()
    local v56 = v55 and (v55:FindFirstChild('Head') or v55:FindFirstChild('HumanoidRootPart'))

    if v56 then
        _CurrentCamera.CFrame = CFrame.new(_CurrentCamera.CFrame.Position, v56.Position + u11)
    end

    local v57 = u41 and u37()
    local v58 = v57 and (v57:FindFirstChild('Torso') or v57:FindFirstChild('UpperTorso'))

    if v58 then
        _CurrentCamera.CFrame = CFrame.new(_CurrentCamera.CFrame.Position, v58.Position + u12)
    end
    if u46 and u47 then
        local _Character = u47.Character

        if _Character then
            local v60 = _Character:FindFirstChild('Head') or _Character:FindFirstChild('HumanoidRootPart')

            if v60 then
                u48 = v60.Position
                _CurrentCamera.CFrame = CFrame.new(_CurrentCamera.CFrame.Position, v60.Position + u11)
            end
        elseif u48 then
            _CurrentCamera.CFrame = CFrame.new(_CurrentCamera.CFrame.Position, u48 + u11)
        end
    end
end)

local v61 = v3:Tab({
    Title = 'ESP / CHAMS',
    Icon = '',
    Locked = false,
})
local u62 = Color3.fromRGB(255, 255, 255)
local u63 = {}
local u64 = true

local function u67(p65)
    if p65 ~= _LocalPlayer and p65.Character then
        local v66 = u63[p65]

        if not v66 then
            v66 = Instance.new('Highlight')
            v66.Parent = p65.Character
            u63[p65] = v66
        end

        v66.FillColor = u62
        v66.FillTransparency = 0.5
        v66.OutlineTransparency = 0
        v66.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
        v66.Enabled = u64
    end
end
local function v69(p68)
    p68.CharacterAdded:Connect(function()
        task.wait(0.05)
        u67(p68)
    end)

    if p68.Character then
        u67(p68)
    end
end

local v70 = _Players
local v71, v72, v73 = ipairs(_Players.GetPlayers(v70))
local u74 = _CurrentCamera
local u75 = _LocalPlayer
local u76 = u62
local u77 = u63
local u78 = u64
local v79 = _Players

while true do
    local v80

    v73, v80 = v71(v72, v73)

    if v73 == nil then
        break
    end

    v69(v80)
end

v79.PlayerAdded:Connect(v69)
v61:Toggle({
    Title = '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Ativar Chams',
    Callback = function(p81)
        u78 = p81

        local v82, v83, v84 = pairs(u77)

        while true do
            local v85

            v84, v85 = v82(v83, v84)

            if v84 == nil then
                break
            end
            if v85.Parent then
                v85.Enabled = p81
            end
        end
    end,
})

local v86 = {
    {
        Name = '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Vermelho',
        Color = Color3.fromRGB(255, 0, 0),
    },
    {
        Name = '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Verde',
        Color = Color3.fromRGB(0, 255, 0),
    },
    {
        Name = '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Azul',
        Color = Color3.fromRGB(0, 0, 255),
    },
    {
        Name = '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Roxo',
        Color = Color3.fromRGB(128, 0, 128),
    },
    {
        Name = '\u{fffd}\u{fffd} Branco',
        Color = Color3.fromRGB(255, 255, 255),
    },
    {
        Name = '\u{fffd}\u{fffd} Preto',
        Color = Color3.fromRGB(0, 0, 0),
    },
}
local v87, v88, v89 = ipairs(v86)

while true do
    local u90

    v89, u90 = v87(v88, v89)

    if v89 == nil then
        break
    end

    v61:Button({
        Title = u90.Name,
        Desc = '',
        Callback = function()
            u76 = u90.Color

            local v91, v92, v93 = pairs(u77)

            while true do
                local v94

                v93, v94 = v91(v92, v93)

                if v93 == nil then
                    break
                end
                if v94.Parent then
                    v94.FillColor = u76
                end
            end
        end,
    })
end

local v95 = v3:Tab({
    Title = 'Player',
    Icon = '',
    Locked = false,
})
local u96 = false
local u97 = 80
local u98 = nil
local u99 = nil
local u100 = nil

v95:Slider({
    Title = 'Fly Speed',
    Step = 1,
    Value = {
        Min = 20,
        Max = 500,
        Default = 80,
    },
    Callback = function(p101)
        u97 = p101
    end,
})
v95:Toggle({
    Title = '\u{fffd}\u{fffd}\u{fe0f} Fly (Mobile + PC)',
    Callback = function(p102)
        u96 = p102

        local _Character2 = u75.Character

        if _Character2 and _Character2:FindFirstChild('HumanoidRootPart') then
            u100 = _Character2.HumanoidRootPart

            if p102 then
                u98 = Instance.new('BodyVelocity')
                u98.MaxForce = Vector3.new(9000000000, 9000000000, 9000000000)
                u98.Velocity = Vector3.zero
                u98.Parent = u100
                u99 = Instance.new('BodyGyro')
                u99.MaxTorque = Vector3.new(9000000000, 9000000000, 9000000000)
                u99.P = 90000
                u99.CFrame = u74.CFrame
                u99.Parent = u100
            else
                if u98 then
                    u98:Destroy()

                    u98 = nil
                end
                if u99 then
                    u99:Destroy()

                    u99 = nil
                end
            end
        end
    end,
})

local _zero = Vector3.zero
local u105 = false
local u106 = nil

_UserInputService.TouchStarted:Connect(function(p107)
    u105 = true
    u106 = p107.Position
end)
_UserInputService.TouchMoved:Connect(function(p108)
    if u105 then
        local v109 = p108.Position - u106

        _zero = u74.CFrame.LookVector * (-v109.Y * 0.01) + u74.CFrame.RightVector * (v109.X * 0.01)
    end
end)
_UserInputService.TouchEnded:Connect(function()
    u105 = false
    _zero = Vector3.zero
end)

local function u111()
    local _zero2 = Vector3.zero

    if _UserInputService:IsKeyDown(Enum.KeyCode.W) then
        _zero2 = _zero2 + u74.CFrame.LookVector
    end
    if _UserInputService:IsKeyDown(Enum.KeyCode.S) then
        _zero2 = _zero2 - u74.CFrame.LookVector
    end
    if _UserInputService:IsKeyDown(Enum.KeyCode.A) then
        _zero2 = _zero2 - u74.CFrame.RightVector
    end
    if _UserInputService:IsKeyDown(Enum.KeyCode.D) then
        _zero2 = _zero2 + u74.CFrame.RightVector
    end
    if _UserInputService:IsKeyDown(Enum.KeyCode.Space) then
        _zero2 = _zero2 + Vector3.new(0, 1, 0)
    end
    if _UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then
        _zero2 = _zero2 - Vector3.new(0, 1, 0)
    end

    return _zero2
end

_RunService.RenderStepped:Connect(function()
    if u96 and (u98 and (u99 and u100)) then
        u99.CFrame = u74.CFrame

        local v112 = _zero + u111()

        if v112.Magnitude > 0 then
            v112 = v112.Unit
        end

        u98.Velocity = v112 * u97
    end
end)

local u113 = false
local u114 = 70
local u115 = nil

v95:Slider({
    Title = 'Walk Speed',
    Step = 1,
    Value = {
        Min = 16,
        Max = 500,
        Default = 70,
    },
    Callback = function(p116)
        u114 = p116
    end,
})
v95:Toggle({
    Title = '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} WalkSpeed (BodyVelocity)',
    Callback = function(p117)
        u113 = p117

        local _Character3 = u75.Character

        if _Character3 and _Character3:FindFirstChild('HumanoidRootPart') then
            local _HumanoidRootPart = _Character3.HumanoidRootPart

            if p117 then
                u115 = Instance.new('BodyVelocity')
                u115.MaxForce = Vector3.new(100000, 0, 100000)
                u115.Velocity = Vector3.zero
                u115.Parent = _HumanoidRootPart
            elseif u115 then
                u115:Destroy()

                u115 = nil
            end
        end
    end,
})
_RunService.RenderStepped:Connect(function()
    if u113 and (u115 and u75.Character) then
        local _Humanoid3 = u75.Character:FindFirstChildOfClass('Humanoid')

        if _Humanoid3 and u75.Character:FindFirstChild('HumanoidRootPart') then
            local _MoveDirection = _Humanoid3.MoveDirection

            if _MoveDirection.Magnitude <= 0 then
                u115.Velocity = Vector3.zero
            else
                u115.Velocity = _MoveDirection * u114
            end
        end
    end
end)

local v122 = v3:Tab({
    Title = 'ShiftLock',
    Icon = '',
    Locked = false,
})
local u123 = false
local u124 = nil

local function u127(p125)
    local _LookVector = p125.LookVector

    return Vector3.new(_LookVector.X, 0, _LookVector.Z).Unit
end

v122:Toggle({
    Title = '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} ShiftLock Real (Fixado)',
    Desc = 'N\u{e3}o vira pra baixo, s\u{f3} segue a dire\u{e7}\u{e3}o horizontal',
    Callback = function(p128)
        u123 = p128

        if u124 then
            u124:Disconnect()

            u124 = nil
        end
        if p128 then
            u124 = _RunService.RenderStepped:Connect(function()
                local _Character4 = u75.Character

                if _Character4 then
                    local _HumanoidRootPart2 = _Character4:FindFirstChild('HumanoidRootPart')

                    if _HumanoidRootPart2 then
                        local v131 = u127(u74.CFrame)

                        _HumanoidRootPart2.CFrame = CFrame.lookAt(_HumanoidRootPart2.Position, _HumanoidRootPart2.Position + v131)
                    end
                else
                    return
                end
            end)
        end
    end,
})
