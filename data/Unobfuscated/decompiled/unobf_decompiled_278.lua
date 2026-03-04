
local u1 = loadstring(game:HttpGet('https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua'))()
local v2 = loadstring(game:HttpGet('https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/SaveManager.lua'))()
local v3 = loadstring(game:HttpGet('https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/InterfaceManager.lua'))()

function Init()
    loadstring(game:HttpGet('https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua'))()
end
function Test()
    print(u1.Options)
end

Init()
Test()

local v4 = u1
local u5 = u1.CreateWindow(v4, {
    Title = 'Code Craft | tsg Premium',
    SubTitle = '1.0.1',
    TabWidth = 160,
    Size = UDim2.fromOffset(500, 350),
    Acrylic = true,
    Theme = 'Dark',
})
local _ = u1.Options
local v6 = u1

u1.Notify(v6, {
    Title = 'Welcome to Code Craft',
    Content = 'Thank you for Buying',
    SubContent = '',
    Duration = 7,
})

local v7 = {
    Tab1 = u5:AddTab({
        Title = 'Player',
        Icon = 'user',
    }),
    Tab2 = u5:AddTab({
        Title = 'Combat',
        Icon = 'swords',
    }),
    Tab3 = u5:AddTab({
        Title = 'Auto Farm',
        Icon = 'axe',
    }),
    Tab4 = u5:AddTab({
        Title = 'TP',
        Icon = 'rbxassetid://101224898003708',
    }),
    Tab5 = u5:AddTab({
        Title = 'Mobility',
        Icon = 'rbxassetid://18949377717',
    }),
    Tab6 = u5:AddTab({
        Title = 'Visual',
        Icon = 'eye',
    }),
    Settings = u5:AddTab({
        Title = 'Settings',
        Icon = 'settings',
    }),
}

v7.Tab1:AddSection('Local Player')
v7.Tab2:AddSection('Kill Aura')
v7.Tab3:AddSection('Auto Pick Up')
v7.Tab5:AddSection('Speed')
v7.Tab6:AddSection('Esp')

local _NoclipToggle = v7.Tab1:AddToggle('NoclipToggle', {
    Title = 'Noclip',
    Default = false,
})
local u9 = nil
local u10 = false
local u11 = {}

local function u17()
    u10 = false

    local function v16()
        if not u10 and game.Players.LocalPlayer.Character then
            local v12, v13, v14 = pairs(game.Players.LocalPlayer.Character:GetDescendants())

            while true do
                local v15

                v14, v15 = v12(v13, v14)

                if v14 == nil then
                    break
                end
                if v15:IsA('BasePart') and v15.CanCollide then
                    u11[v15] = v15.CanCollide
                    v15.CanCollide = false
                end
            end
        end

        wait(0.21)
    end

    u9 = game:GetService('RunService').Stepped:Connect(v16)
end
local function u22()
    if u9 then
        u9:Disconnect()

        u9 = nil
    end

    u10 = true

    local v18, v19, v20 = pairs(u11)

    while true do
        local v21

        v20, v21 = v18(v19, v20)

        if v20 == nil then
            break
        end
        if v20 and v20:IsA('BasePart') then
            v20.CanCollide = v21
        end
    end

    u11 = {}
end

_NoclipToggle:OnChanged(function(p23)
    if p23 then
        u17()
    else
        u22()
    end

    print('Noclip Toggle changed:', p23)
end)

local u24 = nil

local function u26(p25)
    if p25 then
        game:GetService('Players').LocalPlayer:SetAttribute('advanced_cosmetics', true)
        game:GetService('Players').LocalPlayer:SetAttribute('advanced_kingdom_customization', true)

        u24 = task.spawn(function()
            while true do
                task.wait()
                game:GetService('Players').LocalPlayer:SetAttribute('stamina', 1)
            end
        end)
    else
        if u24 then
            task.cancel(u24)

            u24 = nil
        end

        game:GetService('Players').LocalPlayer:SetAttribute('advanced_cosmetics', false)
        game:GetService('Players').LocalPlayer:SetAttribute('advanced_kingdom_customization', false)
    end
end

v7.Tab1:AddToggle('InfiniteStaminaToggle', {
    Title = 'Infinite Stamina',
    Default = false,
}):OnChanged(function(p27)
    print('Infinite Stamina Toggle changed:', p27)
    u26(p27)
end)

local _LocalPlayer = game:GetService('Players').LocalPlayer
local u29 = _LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()

local function u31()
    pcall(function()
        local _fallDamage = u29:FindFirstChild('fallDamage')

        if _fallDamage then
            _fallDamage:Destroy()
        end
    end)
end
local function u32()
    pcall(function() end)
end

v7.Tab1:AddToggle('NoFallDamageToggle', {
    Title = 'No Fall Damage',
    Default = false,
}):OnChanged(function(p33)
    if p33 then
        u31()
    else
        u32()
    end
end)

local _RunService = game:GetService('RunService')
local _LocalPlayer2 = game.Players.LocalPlayer
local u36 = 20
local u37 = false
local u38 = false

local function v44(_)
    if u37 then
        if u38 then
            return
        elseif _LocalPlayer2.Character and _LocalPlayer2.Character:FindFirstChild('Humanoid') then
            local _Humanoid = _LocalPlayer2.Character.Humanoid
            local _HumanoidRootPart = _LocalPlayer2.Character:FindFirstChild('HumanoidRootPart')

            if _HumanoidRootPart then
                _Humanoid.WalkSpeed = u36

                local _Velocity = _HumanoidRootPart.Velocity
                local v42 = Vector3.new(0, _Velocity.Y, 0)
                local _MoveDirection = _Humanoid.MoveDirection

                if _MoveDirection.Magnitude > 0 then
                    _HumanoidRootPart.Velocity = _MoveDirection * u36 + v42
                end
            end
        else
            return
        end
    else
        return
    end
end
local function u46(p45)
    u37 = p45
end

_RunService.Heartbeat:Connect(v44)
v7.Tab1:AddToggle('MyToggle', {
    Title = 'No Slow ',
    Description = '',
    Default = false,
    Callback = function(p47)
        u46(p47)

        if p47 then
            print('No Slow Enabled')
        else
            print('No Slow Disabled')
        end
    end,
})
v7.Tab1:AddSection('Other')
v7.Tab1:AddToggle('MyToggle', {
    Title = 'Anti Staff',
    Description = '',
    Default = false,
    Callback = function(p48)
        if p48 then
            print('No Staff found')
        else
            print('Toggle Off')
        end
    end,
})

local _Players = game:GetService('Players')
local _LocalPlayer3 = _Players.LocalPlayer
local _RunService2 = game:GetService('RunService')
local u52 = 50
local u53 = 30
local u54 = 20
local u55 = 7
local u56 = 7
local u57 = false
local u58 = nil

local function u63(p59, p60)
    local _Character = p59.Character
    local _Character2 = _LocalPlayer3.Character

    if _Character and (_Character2 and (_Character:FindFirstChild('HumanoidRootPart') and _Character2:FindFirstChild('HumanoidRootPart'))) then
        return (_Character.HumanoidRootPart.Position - _Character2.HumanoidRootPart.Position).Magnitude <= p60
    else
        return false
    end
end
local function u67(p64)
    local _TeamColor = p64.TeamColor
    local _TeamColor2 = _LocalPlayer3.TeamColor

    return _TeamColor == BrickColor.new('White') or _TeamColor ~= _TeamColor2
end
local function u77()
    if u57 then
        local _meleePlayer = game:GetService('ReplicatedStorage'):WaitForChild('remoteInterface'):WaitForChild('interactions'):WaitForChild('meleePlayer')
        local v69 = _Players
        local v70, v71, v72 = ipairs(v69:GetPlayers())

        while true do
            local v73

            v72, v73 = v70(v71, v72)

            if v72 == nil then
                break
            end
            if v73 ~= _LocalPlayer3 and (u63(v73, u52) and u67(v73)) then
                local u74 = {1, v73}

                if _meleePlayer then
                    local v75, v76 = pcall(function()
                        _meleePlayer:FireServer(unpack(u74))
                    end)

                    if not v75 then
                        warn('Error firing meleePlayer remote event: ' .. tostring(v76))
                    end
                else
                    warn('meleePlayer remote event not found!')
                end
            end
        end
    end
end
local function u90()
    if u57 then
        u58 = _RunService2.RenderStepped:Connect(function()
            if u57 then
                local v78 = u53
                local v79 = _Players
                local v80, v81, v82 = pairs(v79:GetPlayers())
                local v83 = nil

                while true do
                    local v84

                    v82, v84 = v80(v81, v82)

                    if v82 == nil then
                        break
                    end
                    if v84 ~= _LocalPlayer3 and (u63(v84, u53) and u67(v84)) then
                        local _Character3 = v84.Character
                        local _HumanoidRootPart2 = _LocalPlayer3.Character:FindFirstChild('HumanoidRootPart')

                        if _Character3 and (_Character3:FindFirstChild('Head') and _HumanoidRootPart2) then
                            local _Magnitude = (_HumanoidRootPart2.Position - _Character3.HumanoidRootPart.Position).Magnitude

                            if _Magnitude < v78 then
                                v83 = v84
                                v78 = _Magnitude
                            end
                        end
                    end
                end

                if v83 and v83.Character and v83.Character:FindFirstChild('Head') then
                    local v88 = tick() * u54
                    local v89 = Vector3.new(math.sin(v88) * u55, u56, math.cos(v88) * u55)

                    _LocalPlayer3.Character.HumanoidRootPart.CFrame = CFrame.new(v83.Character.Head.Position) * CFrame.new(v89)
                end
            else
                u58:Disconnect()
            end
        end)
    end
end

v7.Tab2:AddToggle('MyToggle', {
    Title = 'Kill Aura',
    Description = '',
    Default = false,
    Callback = function(p91)
        u57 = p91

        if u57 then
            print('Toggle On')
            u90()

            while u57 do
                u77()
                wait(0.1)
            end
        else
            print('Toggle Off')

            if u58 then
                u58:Disconnect()
            end
        end
    end,
})
v7.Tab2:AddToggle('MyToggle', {
    Title = 'Team Check',
    Description = '',
    Default = false,
    Callback = function(p92)
        if p92 then
            print('Toggle On')
        else
            print('Toggle Off')
        end
    end,
})
v7.Tab2:AddToggle('MyToggle', {
    Title = 'Weapon Reach ',
    Description = '',
    Default = false,
    Callback = function(p93)
        if p93 then
            local u94 = 15
            local u95 = 1

            local function v105()
                local _Players2 = game:GetService('Players')
                local v97 = _Players2:GetPlayers()
                local _LocalPlayer4 = _Players2.LocalPlayer
                local v99, v100, v101 = pairs(v97)

                while true do
                    local v102

                    v101, v102 = v99(v100, v101)

                    if v101 == nil then
                        break
                    end
                    if _LocalPlayer4 ~= v102 then
                        local _Character4 = v102.Character

                        if _Character4 then
                            local _HumanoidRootPart3 = _Character4:FindFirstChild('HumanoidRootPart')

                            if _HumanoidRootPart3 then
                                _HumanoidRootPart3.Size = Vector3.new(u94, u94, u94)
                                _HumanoidRootPart3.Transparency = u95
                                _HumanoidRootPart3.CanCollide = false
                            end
                        end
                    end
                end
            end

            while true do
                v105()
                wait(1.5)
            end
        else
            print('Toggle Off')

            return
        end
    end,
})

local _Players3 = game:GetService('Players')
local _LocalPlayer5 = _Players3.LocalPlayer
local u108 = 30
local u109 = Color3.fromRGB(0, 0, 255)
local u110 = false

local function u113(p111)
    if not p111:FindFirstChild('Highlight') then
        local _Highlight = Instance.new('Highlight')

        _Highlight.Adornee = p111
        _Highlight.FillColor = u109
        _Highlight.FillTransparency = 0.5
        _Highlight.OutlineColor = u109
        _Highlight.OutlineTransparency = 0
        _Highlight.Parent = p111
    end
end
local function u116(p114)
    local _Highlight2 = p114:FindFirstChild('Highlight')

    if _Highlight2 then
        _Highlight2:Destroy()
    end
end
local function u130()
    if u110 then
        local v117 = u108
        local v118 = _Players3
        local v119, v120, v121 = ipairs(v118:GetPlayers())
        local v122 = nil

        while true do
            local v123

            v121, v123 = v119(v120, v121)

            if v121 == nil then
                break
            end
            if v123 ~= _LocalPlayer5 and v123.Character then
                local _magnitude = (_LocalPlayer5.Character.HumanoidRootPart.Position - v123.Character.HumanoidRootPart.Position).magnitude

                if _magnitude < v117 then
                    v122 = v123
                    v117 = _magnitude
                end
            end
        end

        local v125 = _Players3
        local v126, v127, v128 = ipairs(v125:GetPlayers())

        while true do
            local v129

            v128, v129 = v126(v127, v128)

            if v128 == nil then
                break
            end
            if v129.Character then
                if v129 == v122 then
                    u113(v129.Character)
                else
                    u116(v129.Character)
                end
            end
        end
    end
end

v7.Tab2:AddToggle('MyToggle', {
    Title = 'Highlight Target',
    Description = '',
    Default = false,
    Callback = function(p131)
        u110 = p131

        if p131 then
            print('Toggle On')

            while u110 do
                u130()
                wait(1)
            end
        else
            print('Toggle Off')

            local v132 = _Players3
            local v133, v134, v135 = ipairs(v132:GetPlayers())

            while true do
                local v136

                v135, v136 = v133(v134, v135)

                if v135 == nil then
                    break
                end
                if v136.Character then
                    u116(v136.Character)
                end
            end
        end
    end,
})
v7.Tab2:AddSection('Bow System')

local _LocalPlayer6 = game.Players.LocalPlayer
local _CurrentCamera = game.Workspace.CurrentCamera
local u139 = false
local u140 = nil

v7.Tab2:AddToggle('MyToggle', {
    Title = 'Camlock',
    Description = '(Bow)',
    Default = false,
    Callback = function(p141)
        local function u144(p142)
            while u139 and (p142 and p142.Character) and p142.Character:FindFirstChild('HumanoidRootPart') do
                local _Position = p142.Character.HumanoidRootPart.Position

                _CurrentCamera.CFrame = CFrame.new(_CurrentCamera.CFrame.Position, _Position)

                wait(0.1)
            end
        end
        local function u152()
            local _huge = math.huge
            local v146, v147, v148 = ipairs(game.Players:GetPlayers())
            local v149 = nil

            while true do
                local v150

                v148, v150 = v146(v147, v148)

                if v148 == nil then
                    break
                end
                if v150 ~= _LocalPlayer6 and v150.Character and v150.Character:FindFirstChild('HumanoidRootPart') then
                    local _magnitude2 = (_LocalPlayer6.Character.HumanoidRootPart.Position - v150.Character.HumanoidRootPart.Position).magnitude

                    if _magnitude2 < _huge then
                        v149 = v150
                        _huge = _magnitude2
                    end
                end
            end

            if v149 then
                u144(v149)
            end
        end

        if p141 then
            u139 = true

            if u140 then
                u140:Disconnect()

                u140 = nil
            end

            u140 = game:GetService('RunService').RenderStepped:Connect(function()
                if u139 then
                    u152()
                end
            end)

            print('Toggle On')
        else
            u139 = false

            if u140 then
                u140:Disconnect()

                u140 = nil
            end

            print('Toggle Off')
        end
    end,
})

local _LocalPlayer7 = game.Players.LocalPlayer
local _CurrentCamera2 = game.Workspace.CurrentCamera
local u155 = false
local u156 = nil
local u157 = 0.1

local function u162(p158)
    while u155 and (p158 and p158.Character) and p158.Character:FindFirstChild('HumanoidRootPart') do
        local _Position2 = p158.Character.HumanoidRootPart.Position
        local _Position3 = _CurrentCamera2.CFrame.Position
        local v161 = CFrame.new(_Position3, _Position2)

        _CurrentCamera2.CFrame = _CurrentCamera2.CFrame:Lerp(v161, u157)

        wait(0.01)
    end
end
local function u170()
    local _huge2 = math.huge
    local v164, v165, v166 = ipairs(game.Players:GetPlayers())
    local v167 = nil

    while true do
        local v168

        v166, v168 = v164(v165, v166)

        if v166 == nil then
            break
        end
        if v168 ~= _LocalPlayer7 and v168.Character and v168.Character:FindFirstChild('HumanoidRootPart') then
            local _magnitude3 = (_LocalPlayer7.Character.HumanoidRootPart.Position - v168.Character.HumanoidRootPart.Position).magnitude

            if _magnitude3 < _huge2 then
                v167 = v168
                _huge2 = _magnitude3
            end
        end
    end

    if v167 then
        u162(v167)
    end
end

v7.Tab2:AddToggle('MyToggle', {
    Title = 'smooth aimbot',
    Description = '',
    Default = false,
    Callback = function(p171)
        if p171 then
            u155 = true

            if u156 then
                u156:Disconnect()

                u156 = nil
            end

            u156 = game:GetService('RunService').RenderStepped:Connect(function()
                if u155 then
                    u170()
                end
            end)

            print('Prediction Aimbot Enabled')
        else
            u155 = false

            if u156 then
                u156:Disconnect()

                u156 = nil
            end

            print('Prediction Aimbot Disabled')
        end
    end,
})
v7.Tab2:AddToggle('MyToggle', {
    Title = 'Wallbang',
    Description = 'Shoot trougth walls',
    Default = false,
    Callback = function(p172)
        if p172 then
            game:GetService('ReplicatedStorage'):WaitForChild('remoteInterface'):WaitForChild('interactions'):WaitForChild('shoot').OnServerEvent:Connect(function(_, _, _, p173, p174, _)
                local v175 = Ray.new(p173, p174 * 1000)
                local v176, v177 = workspace:FindPartOnRay(v175)

                if v176 then
                    if v176:IsA('BasePart') and v176.CanCollide then
                        print('Wallbang successful!')
                    else
                        print('Hit detected at', v177)
                    end
                end
            end)
            print('Toggle On')
        else
            print('Toggle Off')
        end
    end,
})

local _RunService3 = game:GetService('RunService')
local _Workspace = game:GetService('Workspace')
local _LocalPlayer8 = game.Players.LocalPlayer
local u181 = false

local function u187()
    if u181 then
        local _HumanoidRootPart4 = (_LocalPlayer8.Character or _LocalPlayer8.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart')
        local v183, v184, v185 = pairs(_Workspace:WaitForChild('droppedItems'):GetChildren())

        while true do
            local v186

            v185, v186 = v183(v184, v185)

            if v185 == nil then
                break
            end
            if v186:IsA('BasePart') and (v186.Position - _HumanoidRootPart4.Position).Magnitude <= 9 then
                v186.CFrame = _HumanoidRootPart4.CFrame
            end
        end
    end
end

_RunService3.RenderStepped:Connect(function()
    u187()
end)
v7.Tab3:AddToggle('MyToggle', {
    Title = 'Auto Pick Up',
    Default = false,
}):OnChanged(function(p188)
    u181 = p188
end)
v7.Tab3:AddSection('Auto')

local u189 = false

v7.Tab3:AddToggle('MyToggle', {
    Title = 'Auto Chop',
    Description = '',
    Default = false,
    Callback = function(p190)
        if p190 then
            u189 = true

            local _chop = game:GetService('ReplicatedStorage'):WaitForChild('remoteInterface'):WaitForChild('interactions'):WaitForChild('chop')
            local _LocalPlayer9 = game.Players.LocalPlayer
            local _HumanoidRootPart5 = (_LocalPlayer9.Character or _LocalPlayer9.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart')
            local u194 = 20

            local function v210()
                local _choppable = _Workspace:WaitForChild('worldResources'):WaitForChild('choppable')
                local v196 = u194
                local v197, v198, v199 = pairs(_choppable:GetChildren())
                local u200 = nil

                while true do
                    local v201

                    v199, v201 = v197(v198, v199)

                    if v199 == nil then
                        break
                    end
                    if v201:IsA('Folder') then
                        local v202, v203, v204 = pairs(v201:GetChildren())

                        while true do
                            local v205

                            v204, v205 = v202(v203, v204)

                            if v204 == nil then
                                break
                            end
                            if v205:IsA('Model') and v205.PrimaryPart and (v205.Name:match('Tree') or v205.Name:match('Bush')) then
                                local _Position4 = v205.PrimaryPart.Position
                                local _magnitude4 = (_HumanoidRootPart5.Position - _Position4).magnitude

                                if _magnitude4 <= u194 and _magnitude4 < v196 then
                                    u200 = v205
                                    v196 = _magnitude4
                                end
                            end
                        end
                    end
                end

                if u200 then
                    local v208, v209 = pcall(function()
                        _chop:FireServer(1, u200, u200.PrimaryPart.CFrame)
                    end)

                    if not v208 then
                        print('Error chopping item:', u200.Name, 'Error:', v209)
                    end
                end
            end

            while u189 do
                v210()
                wait(0.5)
            end

            print('Toggle On')
        else
            u189 = false

            print('Toggle Off')
        end
    end,
})

local u211 = false

v7.Tab3:AddToggle('MyToggle', {
    Title = 'Auto Mine',
    Description = '',
    Default = false,
    Callback = function(p212)
        if p212 then
            u211 = true

            local _mine = game:GetService('ReplicatedStorage'):WaitForChild('remoteInterface'):WaitForChild('interactions'):WaitForChild('mine')
            local _LocalPlayer10 = game.Players.LocalPlayer
            local _HumanoidRootPart6 = (_LocalPlayer10.Character or _LocalPlayer10.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart')
            local u216 = 20

            local function v232()
                local _mineable = _Workspace:WaitForChild('worldResources'):WaitForChild('mineable')
                local v218 = u216
                local v219, v220, v221 = pairs(_mineable:GetChildren())
                local u222 = nil

                while true do
                    local v223

                    v221, v223 = v219(v220, v221)

                    if v221 == nil then
                        break
                    end
                    if v223:IsA('Folder') then
                        local v224, v225, v226 = pairs(v223:GetChildren())

                        while true do
                            local v227

                            v226, v227 = v224(v225, v226)

                            if v226 == nil then
                                break
                            end
                            if v227:IsA('Model') and v227.PrimaryPart and (v227.Name:match('Stone') or v227.Name:match('Ore')) then
                                local _Position5 = v227.PrimaryPart.Position
                                local _magnitude5 = (_HumanoidRootPart6.Position - _Position5).magnitude

                                if _magnitude5 <= u216 and _magnitude5 < v218 then
                                    u222 = v227
                                    v218 = _magnitude5
                                end
                            end
                        end
                    end
                end

                if u222 then
                    local v230, v231 = pcall(function()
                        _mine:FireServer(1, u222, u222.PrimaryPart.CFrame)
                    end)

                    if not v230 then
                        print('Error mining item:', u222.Name, 'Error:', v231)
                    end
                end
            end

            while u211 do
                v232()
                wait(0.5)
            end

            print('Toggle On')
        else
            u211 = false

            print('Toggle Off')
        end
    end,
})
v7.Tab3:AddSection('Ai Kill Aura')

local u233 = false

v7.Tab3:AddToggle('MyToggle', {
    Title = 'Mob Aura',
    Description = '',
    Default = false,
    Callback = function(p234)
        if p234 then
            local u235 = 20
            local _LocalPlayer11 = game.Players.LocalPlayer
            local _HumanoidRootPart7 = (_LocalPlayer11.Character or _LocalPlayer11.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart')

            local function u239(p238)
                print('Firing remote for:', p238.Name)
                game:GetService('ReplicatedStorage'):WaitForChild('remoteInterface'):WaitForChild('interactions'):WaitForChild('meleeAI'):FireServer(unpack({1, p238}))
            end
            local function v244()
                while u233 do
                    local v240, v241, v242 = pairs(_Workspace:WaitForChild('AI_Server'):GetChildren())

                    while true do
                        local v243

                        v242, v243 = v240(v241, v242)

                        if v242 == nil then
                            break
                        end
                        if v243:FindFirstChild('HumanoidRootPart') and (_HumanoidRootPart7.Position - v243.HumanoidRootPart.Position).Magnitude <= u235 then
                            u239(v243)
                        end
                    end

                    wait(0.5)
                end
            end

            u233 = true

            print('Toggle On')
            v244()
        else
            u233 = false

            print('Toggle Off')
        end
    end,
})
v7.Tab3:AddToggle('MyToggle', {
    Title = 'Titan Aura',
    Description = 'Suggestion: Use the best sword in the game',
    Default = false,
    Callback = function(p245)
        if p245 then
            print('Kill Aura Enabled')

            _G.KillAuraEnabled = true

            spawn(function()
                local _LocalPlayer12 = game.Players.LocalPlayer
                local _HumanoidRootPart8 = (_LocalPlayer12.Character or _LocalPlayer12.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart')

                while true do
                    if not _G.KillAuraEnabled then
                        return
                    end

                    local v248, v249, v250 = pairs(_Workspace:WaitForChild('AI_Server'):GetChildren())
                    local v251 = 50
                    local v252 = nil

                    while true do
                        local v253

                        v250, v253 = v248(v249, v250)

                        if v250 == nil then
                            v253 = v252
                        end
                        if v253:FindFirstChild('HumanoidRootPart') and (_HumanoidRootPart8.Position - v253.HumanoidRootPart.Position).Magnitude <= v251 then
                            break
                        end
                    end

                    if v253 then
                        local v254 = {1, v253}

                        print('Firing remote for:', v253.Name)

                        local _meleeAI = game:GetService('ReplicatedStorage'):WaitForChild('remoteInterface'):WaitForChild('interactions'):WaitForChild('meleeAI')
                        local v256, v257, v258, v259

                        if _meleeAI then
                            _meleeAI:FireServer(unpack(v254))

                            v256 = 0
                            v257 = 9
                            v258 = 12
                            v259 = 20
                        else
                            print('Remote not found!')

                            v256 = 0
                            v257 = 9
                            v258 = 12
                            v259 = 20
                        end

                        while _G.KillAuraEnabled and (_HumanoidRootPart8.Position - v253.HumanoidRootPart.Position).Magnitude <= v251 do
                            local v260 = math.rad(v256)
                            local v261 = v253.HumanoidRootPart.Position + Vector3.new(v257 * math.cos(v260), v258, v257 * math.sin(v260))

                            _HumanoidRootPart8.CFrame = CFrame.new(v261, v253.HumanoidRootPart.Position)
                            v256 = v256 + v259

                            wait(0.05)
                        end
                    end

                    wait(0.5)
                end
            end)
        else
            print('Kill Aura Disabled')

            _G.KillAuraEnabled = false
        end
    end,
})

local _Players4 = game:GetService('Players')
local _LocalPlayer13 = _Players4.LocalPlayer
local u264 = 'NONE'
local _Teleport = v7.Tab4:AddSection('Teleport')
local _Dropdown = _Teleport:AddDropdown('Dropdown', {
    Title = 'Teleport to player',
    Values = {
        'NONE',
    },
    Multi = false,
    Default = 'NONE',
    Callback = function(p266)
        u264 = p266
    end,
})

local function v274()
    local v268 = _Players4
    local v269, v270, v271 = ipairs(v268:GetPlayers())
    local v272 = {
        'NONE',
    }

    while true do
        local v273

        v271, v273 = v269(v270, v271)

        if v271 == nil then
            break
        end
        if v273 ~= _LocalPlayer13 then
            table.insert(v272, v273.Name)
        end
    end

    _Dropdown:SetValues(v272)

    u264 = 'NONE'
end

_Players4.PlayerAdded:Connect(v274)
_Players4.PlayerRemoving:Connect(v274)
_Teleport:AddButton({
    Title = 'Teleport',
    Description = 'Teleport to the selected player',
    Callback = function()
        if u264 and u264 ~= 'NONE' then
            local v275 = _Players4:FindFirstChild(u264)

            if v275 and v275.Character and v275.Character:FindFirstChild('HumanoidRootPart') then
                _LocalPlayer13.Character:MoveTo(v275.Character.HumanoidRootPart.Position)
            else
                u1:Notify({
                    Title = 'Error',
                    Content = 'Selected player not found!',
                    Duration = 3,
                })
            end
        else
            u1:Notify({
                Title = 'Error',
                Content = 'No player selected!',
                Duration = 3,
            })
        end
    end,
})

local _LocalPlayer14 = game:GetService('Players').LocalPlayer
local _TPLocations = v7.Tab4:AddSection('TP Locations')
local u278 = {
    {
        Name = 'Main Island',
        Position = Vector3.new(-318, 14, 200),
    },
    {
        Name = 'Desert',
        Position = Vector3.new(1223, 14, -252),
    },
    {
        Name = 'Jungle',
        Position = Vector3.new(-1893, 14, 395),
    },
    {
        Name = 'Volcano',
        Position = Vector3.new(1599, 14, 1855),
    },
}
local _Dropdown2 = _TPLocations:AddDropdown('Dropdown', {
    Title = 'Teleport to',
    Values = {
        'NONE',
    },
    Multi = false,
    Default = 'NONE',
    Callback = function(p279)
        selectedPlaceName = p279
    end,
});

(function()
    local v281, v282, v283 = ipairs(u278)
    local v284 = {
        'NONE',
    }

    while true do
        local v285

        v283, v285 = v281(v282, v283)

        if v283 == nil then
            break
        end

        table.insert(v284, v285.Name)
    end

    _Dropdown2:SetValues(v284)

    selectedPlaceName = 'NONE'
end)()
_TPLocations:AddButton({
    Title = 'Teleport',
    Description = 'Teleport to the selected Destination',
    Callback = function()
        if selectedPlaceName and selectedPlaceName ~= 'NONE' then
            local v286, v287, v288 = ipairs(u278)
            local v289 = nil

            while true do
                local v290

                v288, v290 = v286(v287, v288)

                if v288 == nil then
                    v290 = v289

                    break
                end
                if v290.Name == selectedPlaceName then
                    break
                end
            end

            if v290 then
                if _LocalPlayer14.Character and _LocalPlayer14.Character:FindFirstChild('HumanoidRootPart') then
                    _LocalPlayer14.Character:MoveTo(v290.Position)
                else
                    u1:Notify({
                        Title = 'Error',
                        Content = 'Character not found!',
                        Duration = 3,
                    })
                end
            else
                u1:Notify({
                    Title = 'Error',
                    Content = 'Selected place not found!',
                    Duration = 3,
                })
            end
        else
            u1:Notify({
                Title = 'Error',
                Content = 'No place selected!',
                Duration = 3,
            })
        end
    end,
})

local _Players5 = game:GetService('Players')
local _LocalPlayer15 = _Players5.LocalPlayer
local _CurrentCamera3 = _Workspace.CurrentCamera
local _View = v7.Tab4:AddSection('View')
local _Dropdown3 = _View:AddDropdown('Dropdown', {
    Title = 'View',
    Values = {
        'NONE',
    },
    Multi = false,
    Default = 'NONE',
    Callback = function(p295)
        selectedViewName = p295
    end,
});

(function()
    local v297 = _Players5
    local v298, v299, v300 = ipairs(v297:GetPlayers())
    local v301 = {
        'NONE',
    }

    while true do
        local v302

        v300, v302 = v298(v299, v300)

        if v300 == nil then
            break
        end
        if v302 ~= _LocalPlayer15 then
            table.insert(v301, v302.Name)
        end
    end

    _Dropdown3:SetValues(v301)

    selectedViewName = 'NONE'
end)()
_View:AddButton({
    Title = 'View',
    Description = 'View the selected player',
    Callback = function()
        if selectedViewName and selectedViewName ~= 'NONE' then
            local v303 = _Players5:FindFirstChild(selectedViewName)

            if v303 and v303.Character and v303.Character:FindFirstChild('HumanoidRootPart') then
                _CurrentCamera3.CameraSubject = v303.Character.Humanoid
                _CurrentCamera3.CameraType = Enum.CameraType.Attach
            else
                u1:Notify({
                    Title = 'Error',
                    Content = 'Selected player not found or has no character!',
                    Duration = 3,
                })
            end
        else
            u1:Notify({
                Title = 'Error',
                Content = 'No player selected!',
                Duration = 3,
            })
        end
    end,
})
_View:AddButton({
    Title = 'Stop Viewing',
    Description = 'Stop viewing the player and reset camera',
    Callback = function()
        local v304 = _CurrentCamera3
        local v305

        if _LocalPlayer15.Character then
            v305 = _LocalPlayer15.Character:FindFirstChild('Humanoid') or nil
        else
            v305 = nil
        end

        v304.CameraSubject = v305
        _CurrentCamera3.CameraType = Enum.CameraType.Custom
    end,
})

local _RunService4 = game:GetService('RunService')
local _LocalPlayer16 = game.Players.LocalPlayer
local u308 = 30
local u309 = false
local u310 = false
local u311 = nil

local function u317(p312)
    if u309 then
        if u310 then
            return
        elseif _LocalPlayer16.Character and _LocalPlayer16.Character:FindFirstChild('Humanoid') then
            local _Humanoid2 = _LocalPlayer16.Character.Humanoid

            if _LocalPlayer16.Character:FindFirstChild('HumanoidRootPart') then
                local _MoveDirection2 = _Humanoid2.MoveDirection
                local v315 = u308 - _Humanoid2.WalkSpeed
                local v316 = _MoveDirection2 * p312 * v315

                _LocalPlayer16.Character:TranslateBy(v316)
            end
        else
            return
        end
    else
        return
    end
end
local function u319(p318)
    u309 = p318
end

v7.Tab5:AddToggle('MyToggle', {
    Title = 'Normal',
    Description = '',
    Default = false,
    Callback = function(p320)
        if p320 then
            print('Toggle On')
            u319(true)

            if not u311 then
                u311 = _RunService4.Heartbeat:Connect(u317)
            end
        else
            print('Toggle Off')
            u319(false)

            if u311 then
                u311:Disconnect()

                u311 = nil
            end
        end
    end,
})

local _RunService5 = game:GetService('RunService')
local _LocalPlayer17 = game.Players.LocalPlayer
local u323 = 50
local u324 = false
local u325 = false
local u326 = nil

local function u332(p327)
    if u324 then
        if u325 then
            return
        elseif _LocalPlayer17.Character and _LocalPlayer17.Character:FindFirstChild('Humanoid') then
            local _Humanoid3 = _LocalPlayer17.Character.Humanoid

            if _LocalPlayer17.Character:FindFirstChild('HumanoidRootPart') then
                local _MoveDirection3 = _Humanoid3.MoveDirection
                local v330 = u323 - _Humanoid3.WalkSpeed
                local v331 = _MoveDirection3 * p327 * v330

                _LocalPlayer17.Character:TranslateBy(v331)
            end
        else
            return
        end
    else
        return
    end
end
local function u334(p333)
    u324 = p333
end

v7.Tab5:AddToggle('MyToggle', {
    Title = 'Medium',
    Description = '',
    Default = false,
    Callback = function(p335)
        if p335 then
            print('Toggle On')
            u334(true)

            if not u326 then
                u326 = _RunService5.Heartbeat:Connect(u332)
            end
        else
            print('Toggle Off')
            u334(false)

            if u326 then
                u326:Disconnect()

                u326 = nil
            end
        end
    end,
})

local _RunService6 = game:GetService('RunService')
local _LocalPlayer18 = game.Players.LocalPlayer
local u338 = 60
local u339 = false
local u340 = false
local u341 = nil

local function u347(p342)
    if u339 then
        if u340 then
            return
        elseif _LocalPlayer18.Character and _LocalPlayer18.Character:FindFirstChild('Humanoid') then
            local _Humanoid4 = _LocalPlayer18.Character.Humanoid

            if _LocalPlayer18.Character:FindFirstChild('HumanoidRootPart') then
                local _MoveDirection4 = _Humanoid4.MoveDirection
                local v345 = u338 - _Humanoid4.WalkSpeed
                local v346 = _MoveDirection4 * p342 * v345

                _LocalPlayer18.Character:TranslateBy(v346)
            end
        else
            return
        end
    else
        return
    end
end
local function u349(p348)
    u339 = p348
end

v7.Tab5:AddToggle('MyToggle', {
    Title = 'Max',
    Description = '',
    Default = false,
    Callback = function(p350)
        if p350 then
            print('Toggle On')
            u349(true)

            if not u341 then
                u341 = _RunService6.Heartbeat:Connect(u347)
            end
        else
            print('Toggle Off')
            u349(false)

            if u341 then
                u341:Disconnect()

                u341 = nil
            end
        end
    end,
})
v7.Tab5:AddSection('Jump')
v7.Tab5:AddToggle('MyToggle', {
    Title = 'Medium (Jump)',
    Description = '',
    Default = false,
    Callback = function(p351)
        local _Character5 = game.Players.LocalPlayer.Character

        if p351 then
            _Character5.Humanoid.JumpPower = 100

            print('Jump Power changed')
            print('Toggle On')
        else
            _Character5.Humanoid.JumpPower = 50

            print('Toggle Off')
        end
    end,
})
v7.Tab5:AddToggle('MyToggle', {
    Title = 'Max (Jump)',
    Description = '',
    Default = false,
    Callback = function(p353)
        local _Character6 = game.Players.LocalPlayer.Character

        if p353 then
            _Character6.Humanoid.JumpPower = 120

            print('Jump Power changed')
            print('Toggle On')
        else
            _Character6.Humanoid.JumpPower = 50

            print('Toggle Off')
        end
    end,
})
v7.Tab5:AddSection('Fly GUI')

local _LocalPlayer19 = game.Players.LocalPlayer
local _HumanoidRootPart9 = (_LocalPlayer19.Character or _LocalPlayer19.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart')
local u357 = 30
local u358 = 50
local u359 = 40
local _zero = Vector3.zero
local u361 = false
local u362 = false

local function u365()
    while u361 do
        local _Position6 = _HumanoidRootPart9.Position
        local v364 = _zero

        if _zero.Y ~= 0 then
            v364 = _zero * u357
        end
        if u362 then
            v364 = v364 + _HumanoidRootPart9.CFrame.LookVector * u358
        end
        if u359 < _Position6.Y and _zero.Y > 0 then
            v364 = Vector3.new(v364.X, 0, v364.Z)
        end

        _HumanoidRootPart9.Velocity = v364

        print('Direction:', _zero, 'Velocity:', _HumanoidRootPart9.Velocity)
        wait(0.03)
    end
end
local function u367(p366)
    _zero = p366

    if not u361 then
        u361 = true
        _HumanoidRootPart9.Anchored = false

        u365()
    end
end
local function u368()
    u361 = false
    u362 = false
    _HumanoidRootPart9.Velocity = Vector3.zero
    _HumanoidRootPart9.Anchored = false
end
local function u373()
    local _ScreenGui = Instance.new('ScreenGui')
    local _TextButton = Instance.new('TextButton')
    local _TextButton2 = Instance.new('TextButton')
    local _TextButton3 = Instance.new('TextButton')

    _ScreenGui.Parent = _LocalPlayer19.PlayerGui
    _TextButton.Size = UDim2.new(0, 80, 0, 40)
    _TextButton.Position = UDim2.new(0, 10, 0, 10)
    _TextButton.Text = 'Fly'
    _TextButton.BackgroundColor3 = Color3.fromRGB(0, 0, 255)
    _TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextButton.Parent = _ScreenGui
    _TextButton2.Size = UDim2.new(0, 80, 0, 40)
    _TextButton2.Position = UDim2.new(1, -90, 0, 10)
    _TextButton2.Text = 'Fly Forward'
    _TextButton2.BackgroundColor3 = Color3.fromRGB(0, 0, 255)
    _TextButton2.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextButton2.Parent = _ScreenGui
    _TextButton3.Size = UDim2.new(0, 80, 0, 40)
    _TextButton3.Position = UDim2.new(1, -90, 0, 60)
    _TextButton3.Text = 'Stop Flying'
    _TextButton3.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
    _TextButton3.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextButton3.Parent = _ScreenGui

    _TextButton.MouseButton1Click:Connect(function()
        u367(Vector3.new(0, 1, 0))
    end)
    _TextButton2.MouseButton1Down:Connect(function()
        u362 = true
    end)
    _TextButton2.MouseButton1Up:Connect(function()
        u362 = false
    end)
    _TextButton3.MouseButton1Click:Connect(function()
        u368()
    end)
end

v7.Tab5:AddButton({
    Title = 'Fly GUI',
    Description = 'Open the flying  GUI',
    Callback = function()
        u373()
    end,
})

local _HighlightToggle = v7.Tab6:AddToggle('HighlightToggle', {
    Title = 'Name esp',
    Default = false,
})

local function u381(p375)
    local _Character7 = p375.Character
    local v377 = _Character7 and _Character7:FindFirstChild('HumanoidRootPart')

    if v377 then
        local _BoxHandleAdornment = Instance.new('BoxHandleAdornment', v377)

        _BoxHandleAdornment.Color3 = p375.TeamColor.Color
        _BoxHandleAdornment.Adornee = v377
        _BoxHandleAdornment.AlwaysOnTop = true
        _BoxHandleAdornment.ZIndex = 1
        _BoxHandleAdornment.Transparency = 0.5

        local _BillboardGui = Instance.new('BillboardGui')

        _BillboardGui.Adornee = v377
        _BillboardGui.Size = UDim2.new(0, 100, 0, 50)
        _BillboardGui.StudsOffset = Vector3.new(0, 3, 0)
        _BillboardGui.AlwaysOnTop = true
        _BillboardGui.Parent = _Character7

        local _TextBox = Instance.new('TextBox', _BillboardGui)

        _TextBox.Text = p375.Name
        _TextBox.BackgroundTransparency = 1
        _TextBox.Size = UDim2.new(1, 0, 1, 0)
        _TextBox.Position = UDim2.new(0, 0, 0, 0)
        _TextBox.TextColor3 = p375.TeamColor.Color
        _TextBox.TextSize = 14
        _TextBox.Font = Enum.Font.SourceSansBold
        _TextBox.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
        _TextBox.TextStrokeTransparency = 0.15
    end
end
local function u391()
    local v382, v383, v384 = ipairs(game:GetService('Players'):GetPlayers())

    while true do
        local v385

        v384, v385 = v382(v383, v384)

        if v384 == nil then
            break
        end

        local _Character8 = v385.Character

        if _Character8 then
            local v387, v388, v389 = ipairs(_Character8:GetChildren())

            while true do
                local v390

                v389, v390 = v387(v388, v389)

                if v389 == nil then
                    break
                end
                if v390:IsA('BoxHandleAdornment') or v390:IsA('BillboardGui') then
                    v390:Destroy()
                end
            end
        end
    end
end
local function u397()
    u391()

    local _LocalPlayer20 = game:GetService('Players').LocalPlayer
    local v393, v394, v395 = ipairs(game:GetService('Players'):GetPlayers())

    while true do
        local v396

        v395, v396 = v393(v394, v395)

        if v395 == nil then
            break
        end
        if v396 ~= _LocalPlayer20 then
            u381(v396)
        end
    end
end
local function u398()
    while _HighlightToggle.Value do
        u397()

        r = math.random(0, 255)
        g = math.random(0, 255)
        b = math.random(0, 255)
        u109 = Color3.fromRGB(r, g, b)

        wait(2)
    end
end

local v399 = _HighlightToggle

_HighlightToggle.OnChanged(v399, function(p400)
    if p400 then
        spawn(u398)
    else
        u391()
    end

    print('Highlight Toggle changed:', p400)
end)
v7.Tab6:AddToggle('MyToggle', {
    Title = 'Highlight Esp',
    Description = '',
    Default = false,
    Callback = function(p401)
        local _Players6 = game:GetService('Players')
        local _Debris = game:GetService('Debris')
        local _LocalPlayer21 = _Players6.LocalPlayer
        local v405 = nil
        local u406 = p401

        if p401 then
            local function u411(p407)
                if p407 ~= _LocalPlayer21 then
                    local _Character9 = p407.Character

                    if _Character9 then
                        local _Highlight3 = _Character9:FindFirstChild('Highlight')

                        if _Highlight3 then
                            _Highlight3:Destroy()
                        end

                        local _Highlight4 = Instance.new('Highlight')

                        _Highlight4.Name = 'Highlight'
                        _Highlight4.Adornee = _Character9
                        _Highlight4.Parent = _Character9
                        _Highlight4.FillColor = Color3.fromRGB(255, 0, 0)
                        _Highlight4.OutlineColor = Color3.fromRGB(255, 255, 255)
                        _Highlight4.OutlineTransparency = 0.5

                        _Debris:AddItem(_Highlight4, 10)
                    end
                else
                    return
                end
            end
            local function u417()
                local v412 = _Players6
                local v413, v414, v415 = pairs(v412:GetPlayers())

                while true do
                    local v416

                    v415, v416 = v413(v414, v415)

                    if v415 == nil then
                        break
                    end
                    if v416.Character then
                        u411(v416)
                    end
                end
            end

            u417()
            _Players6.PlayerAdded:Connect(function(p418)
                p418.CharacterAdded:Connect(function()
                    u411(p418)
                end)
            end)
            spawn(function()
                while u406 do
                    u417()
                    wait(43200)
                end
            end)
            print('Toggle On')
        else
            (function()
                local v419 = _Players6
                local v420, v421, v422 = pairs(v419:GetPlayers())

                while true do
                    local v423

                    v422, v423 = v420(v421, v422)

                    if v422 == nil then
                        break
                    end
                    if v423.Character then
                        local _Highlight5 = v423.Character:FindFirstChild('Highlight')

                        if _Highlight5 then
                            _Highlight5:Destroy()
                        end
                    end
                end
            end)()

            if v405 then
                v405:Disconnect()
            end

            print('Toggle Off')
        end
    end,
})
v7.Tab6:AddSection('Player')
v7.Tab6:AddToggle('MyToggle', {
    Title = 'Health Esp',
    Description = '',
    Default = false,
    Callback = function(p425)
        if p425 then
            local _Players7 = game:GetService('Players')
            local _RunService7 = game:GetService('RunService')
            local _ScreenGui2 = Instance.new('ScreenGui')

            _ScreenGui2.Name = 'HealthESP'
            _ScreenGui2.Parent = _Players7.LocalPlayer:WaitForChild('PlayerGui')

            local function u430(_)
                local _TextLabel = Instance.new('TextLabel')

                _TextLabel.Size = UDim2.new(0, 100, 0, 20)
                _TextLabel.BackgroundTransparency = 1
                _TextLabel.TextColor3 = Color3.fromRGB(255, 0, 0)
                _TextLabel.TextStrokeTransparency = 0.5
                _TextLabel.TextScaled = true
                _TextLabel.Visible = false
                _TextLabel.Parent = _ScreenGui2

                return _TextLabel
            end
            local function u440(p431, p432)
                local _Character10 = p431.Character

                if _Character10 then
                    local _Humanoid5 = _Character10:FindFirstChildOfClass('Humanoid')

                    if _Humanoid5 then
                        p432.Visible = true

                        local _Health = _Humanoid5.Health
                        local _MaxHealth = _Humanoid5.MaxHealth

                        p432.Text = string.format('Health: %d/%d', _Health, _MaxHealth)

                        local _Head = _Character10:FindFirstChild('Head')

                        if _Head then
                            local _Position7 = _Head.Position
                            local v439, _ = _Workspace.CurrentCamera:WorldToScreenPoint(_Position7)

                            p432.Position = UDim2.new(0, v439.X - 50, 0, v439.Y - 30)
                        end
                    else
                        p432.Visible = false
                    end
                end
            end
            local function v443(p441)
                local u442 = u430(p441)

                _RunService7.RenderStepped:Connect(function()
                    u440(p441, u442)
                end)
            end

            local v444, v445, v446 = ipairs(_Players7:GetPlayers())

            while true do
                local v447

                v446, v447 = v444(v445, v446)

                if v446 == nil then
                    break
                end
                if v447 ~= _Players7.LocalPlayer then
                    v443(v447)
                end
            end

            _Players7.PlayerAdded:Connect(v443)
            print('Toggle On')
        else
            local _HealthESP = _Players5.LocalPlayer:FindFirstChild('PlayerGui'):FindFirstChild('HealthESP')

            if _HealthESP then
                _HealthESP:Destroy()
            end

            print('Toggle Off')
        end
    end,
})
v2:SetLibrary(u1)
v3:SetLibrary(u1)
v2:IgnoreThemeSettings()
v2:SetIgnoreIndexes({})
v3:SetFolder('FluentScriptHub')
v2:SetFolder('FluentScriptHub/specific-game')
v3:BuildInterfaceSection(v7.Settings)
v2:BuildConfigSection(v7.Settings)
u5:SelectTab(1)

local v449 = u1

u1.Notify(v449, {
    Title = 'Code Craft ',
    Content = 'The script has  loaded.',
    Duration = 8,
})
v2:LoadAutoloadConfig()

local _ScreenGui3 = Instance.new('ScreenGui')

_ScreenGui3.Parent = game.CoreGui

local _ImageButton = Instance.new('ImageButton')

_ImageButton.Size = UDim2.new(0, 50, 0, 50)
_ImageButton.Position = UDim2.new(0, 10, 1, -80)
_ImageButton.BackgroundColor3 = Color3.fromRGB(85, 170, 255)
_ImageButton.Image = 'rbxassetid://97187214810609'
_ImageButton.Parent = _ScreenGui3

local _UICorner = Instance.new('UICorner')

_UICorner.CornerRadius = UDim.new(1, 0)
_UICorner.Parent = _ImageButton

_ImageButton.MouseButton1Click:Connect(function()
    u5:Minimize()
end)

local _ImageButton2 = Instance.new('ImageButton')

_ImageButton2.Size = UDim2.new(0, 50, 0, 50)
_ImageButton2.Position = UDim2.new(0, 10, 1, -80)
_ImageButton2.BackgroundColor3 = Color3.fromRGB(85, 170, 255)
_ImageButton2.Image = 'rbxassetid://97187214810609'
_ImageButton2.Visible = false
_ImageButton2.Parent = _ScreenGui3

_ImageButton2.MouseButton1Click:Connect(function()
    u5:Restore()
end)
u5.Minimized:Connect(function(p454)
    _ImageButton.Visible = not p454
    _ImageButton2.Visible = p454
end)
