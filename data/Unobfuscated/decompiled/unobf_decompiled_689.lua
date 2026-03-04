
local _player = loadstring(game:HttpGet('https://pastebin.com/raw/sSMNbG3r'))():addESP('player', {
    tag = true,
    distance = true,
    outline = true,
    nolplr = true,
    outlineSameAsFill = true,
    customColor = function(p1)
        if p1 ~= game.Players.LocalPlayer then
            if p1:FindFirstChild('Hammer') then
                return Color3.fromRGB(225, 50, 44)
            end
            if not p1:FindFirstChild('Hammer') then
                local _ = Color3.fromRGB
            end
        end
    end,
})
local v3 = _player

_player.Value(v3, false)
loadstring(game:HttpGet('https://pastebin.com/raw/wycRVF7n'))()

local v4 = loadstring(game:HttpGet('https://raw.githubusercontent.com/lyyaini/lon/main/liliu'))():Window('\u{9f99}\u{811a}\u{672c}\u{2014}\u{2014}\u{901a}\u{7528}\u{529f}\u{80fd}', Color3.fromRGB(102, 255, 153), Enum.KeyCode.F6)
local u5 = {
    dropdown = {},
    stopcar = false,
}

function shuaxinlb(p6)
    u5.dropdown = {}

    if p6 == true then
        local v7 = next
        local v8, v9 = game.Players:GetChildren()

        while true do
            local v10

            v9, v10 = v7(v8, v9)

            if v9 == nil then
                break
            end

            table.insert(u5.dropdown, v10.Name)
        end
    else
        local v11 = next
        local v12, v13 = game.Players:GetChildren()

        while true do
            local v14

            v13, v14 = v11(v12, v13)

            if v13 == nil then
                break
            end
            if v14 ~= lp then
                table.insert(u5.dropdown, v14.Name)
            end
        end
    end
end

shuaxinlb(true)

local v15 = v4:Tab('\u{901a}\u{7528}\u{529f}\u{80fd}')
local v16 = v4:Tab('\u{81ea}\u{5b9a}\u{4e49}\u{9a82}\u{4eba}')
local v17 = v4:Tab('\u{6218}\u{6597}\u{529f}\u{80fd}')
local v18 = v4:Tab('\u{4eba}\u{7269}\u{8bbe}\u{7f6e}')
local __2 = v4:Tab('\u{9910}\u{5385}\u{5927}\u{4ea8}2')

v15:Toggle('\u{4eba}\u{7269}\u{663e}\u{793a}', false, function(p20)
    print('Esp Enabled', p20)

    getgenv().WhyDoYouSeeItFukingFreak = p20

    _player:Value(getgenv().WhyDoYouSeeItFukingFreak)
end)
v15:Toggle('\u{4eba}\u{7269}\u{900f}\u{89c6}', false, function(p21)
    getgenv().enabled = p21
    getgenv().filluseteamcolor = true
    getgenv().outlineuseteamcolor = true
    getgenv().fillcolor = Color3.new(0, 0, 0)
    getgenv().outlinecolor = Color3.new(1, 1, 1)
    getgenv().filltrans = 0.2
    getgenv().outlinetrans = 0.3

    loadstring(game:HttpGet('https://pastebin.com/raw/37GQFAWP'))()
end)

local u22 = false

v15:Toggle('\u{5f69}\u{8272}\u{4e16}\u{754c}', false, function(p23)
    if p23 then
        u22 = false

        local v24 = Enum.Material:GetEnumItems()
        local v25, v26, v27 = pairs(game.Workspace:GetDescendants())
        local u28 = {}

        while true do
            local v29

            v27, v29 = v25(v26, v27)

            if v27 == nil then
                break
            end
            if v29:IsA('BasePart') then
                table.insert(u28, v29)
            end
        end

        game.Workspace.DescendantAdded:Connect(function(p30)
            if p30:IsA('BasePart') then
                table.insert(u28, p30)
            end
        end)

        while task.wait(0.025) do
            local v31, v32, v33 = pairs(u28)

            while true do
                local v34

                v33, v34 = v31(v32, v33)

                if v33 == nil then
                    break
                end

                v34.Material = v24[math.random(1, #v24)]
                v34.Color = Color3.fromRGB(math.random(0, 255), math.random(0, 255), math.random(0, 255))

                if u22 then
                    break
                end
            end
        end
    else
        u22 = true
    end
end)
v15:Toggle('\u{58f0}\u{97f3}\u{6298}\u{78e8}', false, function(p35)
    if p35 then
        getgenv().long = true

        while getgenv().long do
            if game:GetService('SoundService').RespectFilteringEnabled ~= false then
                game:GetService('StarterGui'):SetCore('SendNotification', {
                    Title = '\u{5f00}\u{542f}\u{5931}\u{8d25}',
                    Text = '\u{63d0}\u{793a}:\u{8be5}\u{670d}\u{52a1}\u{5668}\u{6240}\u{6709}\u{4eba}\u{90fd}\u{542c}\u{4e0d}\u{89c1}',
                    Icon = 'rbxassetid://12517382532',
                })
            else
                game:GetService('StarterGui'):SetCore('SendNotification', {
                    Title = '\u{5f00}\u{542f}\u{6210}\u{529f}',
                    Text = '\u{63d0}\u{793a}:\u{8be5}\u{670d}\u{52a1}\u{5668}\u{6240}\u{6709}\u{4eba}\u{90fd}\u{80fd}\u{542c}\u{89c1}',
                    Icon = 'rbxassetid://12517387637',
                })
            end

            while wait() do
                local v36 = next
                local v37, v38 = workspace:GetDescendants()

                while true do
                    local v39

                    v38, v39 = v36(v37, v38)

                    if v38 == nil then
                        break
                    end
                    if v39:IsA('Sound') then
                        v39.Volume = 10

                        v39:Play()
                    end
                end
            end
        end
    else
        getgenv().long = false

        if game:GetService('SoundService').RespectFilteringEnabled ~= false then
            game:GetService('StarterGui'):SetCore('SendNotification', {
                Title = '\u{5173}\u{95ed}\u{6210}\u{529f}',
                Text = '\u{63d0}\u{793a}:\u{9759}\u{97f3}\u{4e86}\u{50bb}\u{86cb}',
                Icon = 'rbxassetid://12517387637',
            })
        else
            game:GetService('StarterGui'):SetCore('SendNotification', {
                Title = '\u{5173}\u{95ed}\u{6210}\u{529f}',
                Text = '\u{63d0}\u{793a}:\u{9759}\u{97f3}\u{4e86}\u{50bb}\u{86cb}',
                Icon = 'rbxassetid://12517387637',
            })
        end

        while wait() do
            local v40 = next
            local v41, v42 = workspace:GetDescendants()

            while true do
                local v43

                v42, v43 = v40(v41, v42)

                if v42 == nil then
                    break
                end
                if v43:IsA('Sound') then
                    v43.Volume = 10

                    v43:Destroy()
                end
            end
        end
    end
end)
v16:Toggle('\u{5f00}\u{59cb}\u{603c}\u{4eba}\u{ff08}\u{5148}\u{81ea}\u{5b9a}\u{4e49}\u{4e00}\u{53e5}\u{8bdd}\u{ff09}', false, function(p44)
    long = p44

    while long do
        wait()
        game:GetService('ReplicatedStorage').DefaultChatSystemChatEvents.SayMessageRequest:FireServer(huaq, 'All')
        wait(1)
        game:GetService('ReplicatedStorage').DefaultChatSystemChatEvents.SayMessageRequest:FireServer(huaw, 'All')
        wait(1)
        game:GetService('ReplicatedStorage').DefaultChatSystemChatEvents.SayMessageRequest:FireServer(huae, 'All')
        wait(1)
        game:GetService('ReplicatedStorage').DefaultChatSystemChatEvents.SayMessageRequest:FireServer(huar, 'All')
        wait(1)
        game:GetService('ReplicatedStorage').DefaultChatSystemChatEvents.SayMessageRequest:FireServer(huat, 'All')
        wait(1)
        game:GetService('ReplicatedStorage').DefaultChatSystemChatEvents.SayMessageRequest:FireServer(huay, 'All')
        wait(1)
        game:GetService('ReplicatedStorage').DefaultChatSystemChatEvents.SayMessageRequest:FireServer(huau, 'All')
        wait(1)
        game:GetService('ReplicatedStorage').DefaultChatSystemChatEvents.SayMessageRequest:FireServer(huai, 'All')
        wait(1)
        game:GetService('ReplicatedStorage').DefaultChatSystemChatEvents.SayMessageRequest:FireServer(huao, 'All')
        wait(1)
        game:GetService('ReplicatedStorage').DefaultChatSystemChatEvents.SayMessageRequest:FireServer(huap, 'All')
    end
end)
v16:Textbox('\u{81ea}\u{5b9a}\u{4e49}\u{7b2c}\u{4e00}\u{53e5}\u{8bdd}', false, function(p45)
    huaq = p45
end)
v16:Textbox('\u{81ea}\u{5b9a}\u{4e49}\u{7b2c}\u{4e8c}\u{53e5}\u{8bdd}', false, function(p46)
    huaw = p46
end)
v16:Textbox('\u{81ea}\u{5b9a}\u{4e49}\u{7b2c}\u{4e09}\u{53e5}\u{8bdd}', false, function(p47)
    huae = p47
end)
v16:Textbox('\u{81ea}\u{5b9a}\u{4e49}\u{7b2c}\u{56db}\u{53e5}\u{8bdd}', false, function(p48)
    huar = p48
end)
v16:Textbox('\u{81ea}\u{5b9a}\u{4e49}\u{7b2c}\u{4e94}\u{53e5}\u{8bdd}', false, function(p49)
    huat = p49
end)
v16:Textbox('\u{81ea}\u{5b9a}\u{4e49}\u{7b2c}\u{516d}\u{53e5}\u{8bdd}', false, function(p50)
    huay = p50
end)
v16:Textbox('\u{81ea}\u{5b9a}\u{4e49}\u{7b2c}\u{4e03}\u{53e5}\u{8bdd}', false, function(p51)
    huau = p51
end)
v16:Textbox('\u{81ea}\u{5b9a}\u{4e49}\u{7b2c}\u{516b}\u{53e5}\u{8bdd}', false, function(p52)
    huai = p52
end)
v16:Textbox('\u{81ea}\u{5b9a}\u{4e49}\u{7b2c}\u{4e5d}\u{53e5}\u{8bdd}', false, function(p53)
    huao = p53
end)
v16:Textbox('\u{81ea}\u{5b9a}\u{4e49}\u{7b2c}\u{5341}\u{53e5}\u{8bdd}', false, function(p54)
    huap = p54
end)
v17:Toggle('\u{4eba}\u{7269}\u{7a7f}\u{5899}', false, function(p55)
    if p55 then
        Noclip = true
        Stepped = game.RunService.Stepped:Connect(function()
            if Noclip ~= true then
                Stepped:Disconnect()
            else
                local v56, v57, v58 = pairs(game.Workspace:GetChildren())

                while true do
                    local v59

                    v58, v59 = v56(v57, v58)

                    if v58 == nil then
                        break
                    end
                    if v59.Name == game.Players.LocalPlayer.Name then
                        local v60, v61, v62 = pairs(game.Workspace[game.Players.LocalPlayer.Name]:GetChildren())

                        while true do
                            local v63

                            v62, v63 = v60(v61, v62)

                            if v62 == nil then
                                break
                            end
                            if v63:IsA('BasePart') then
                                v63.CanCollide = false
                            end
                        end
                    end
                end
            end
        end)
    else
        Noclip = false
    end
end)
v17:Toggle('\u{5b50}\u{5f39}\u{8ffd}\u{8e2a}', false, function(p64)
    if p64 == true then
        getgenv().hitboxexpand = true

        hitboxExpand()
    else
        getgenv().hitboxexpand = false

        disablehitboxExpand()
    end
end)
v17:Textbox('\u{81ea}\u{5b9a}\u{4e49}\u{8303}\u{56f4}\u{5927}\u{5c0f}', false, function(p65)
    l = p65
end)
v17:Toggle('\u{5f00}/\u{5173}\u{8303}\u{56f4}', false, function(p66)
    if p66 == true then
        getgenv().hitboxexpand = true

        hitboxExpandl()
    else
        getgenv().hitboxexpand = false

        disablehitboxExpandl()
    end
end)
v17:Button('\u{98de}\u{884c}\u{811a}\u{672c}', function()
    loadstring(game:HttpGet('https://pastebin.com/raw/jB4GKfxC'))()
end)
v17:Textbox('\u{6c7d}\u{8f66}\u{98de}\u{884c}\u{901f}\u{5ea6}\u{8bbe}\u{7f6e}', false, function(p67)
    while true do
        game.Players.LocalPlayer.Character.HumanoidRootPart.Anchored = false

        game.Players.LocalPlayer.Character.HumanoidRootPart:FindFirstChildOfClass('BodyVelocity'):Destroy()
        game.Players.LocalPlayer.Character.HumanoidRootPart:FindFirstChildOfClass('BodyGyro'):Destroy()
        wait()

        local _BodyVelocity = Instance.new('BodyVelocity', game.Players.LocalPlayer.Character.HumanoidRootPart)
        local _BodyGyro = Instance.new('BodyGyro', game.Players.LocalPlayer.Character.HumanoidRootPart)

        _BodyGyro.MaxTorque = Vector3.new(math.huge, math.huge, math.huge)
        _BodyGyro.D = 5000
        _BodyGyro.P = 50000
        _BodyGyro.CFrame = game.Workspace.CurrentCamera.CFrame
        _BodyVelocity.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
        _BodyVelocity.Velocity = game.Workspace.CurrentCamera.CFrame.LookVector * p67
    end
end)
v17:Toggle('\u{5f00}/\u{5173}\u{6c7d}\u{8f66}\u{98de}\u{884c}', false, function(p70)
    if p70 then
        local _BodyVelocity2 = Instance.new('BodyVelocity', game.Players.LocalPlayer.Character.HumanoidRootPart)
        local _BodyGyro2 = Instance.new('BodyGyro', game.Players.LocalPlayer.Character.HumanoidRootPart)

        _BodyGyro2.MaxTorque = Vector3.new(math.huge, math.huge, math.huge)
        _BodyGyro2.D = 5000
        _BodyGyro2.P = 50000
        _BodyGyro2.CFrame = game.Workspace.CurrentCamera.CFrame
        _BodyVelocity2.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
    else
        game.Players.LocalPlayer.Character.HumanoidRootPart:FindFirstChildOfClass('BodyVelocity'):Destroy()
        game.Players.LocalPlayer.Character.HumanoidRootPart:FindFirstChildOfClass('BodyGyro'):Destroy()
    end
end)
v18:Dropdown('\u{73a9}\u{5bb6}\u{5217}\u{8868}', u5.dropdown, function(p73)
    min = p73
end)
v18:Textbox('\u{5217}\u{8868}\u{627e}\u{4e0d}\u{5230}\u{8f93}\u{5165}\u{7528}\u{6237}\u{540d}', false, function(p74)
    min = p74
end)
v18:Button('\u{7529}\u{98de}', function()
    local v75 = {min}
    local _Players = game:GetService('Players')
    local _LocalPlayer = _Players.LocalPlayer
    local u78 = false

    local function v86(p79)
        local v80 = p79:lower()

        if v80 == 'all' or v80 == 'others' then
            u78 = true

            return
        elseif v80 == 'random' then
            local v81 = _Players:GetPlayers()

            if table.find(v81, _LocalPlayer) then
                table.remove(v81, table.find(v81, _LocalPlayer))
            end

            return v81[math.random(#v81)]
        elseif v80 ~= 'random' and (v80 ~= 'all' and v80 ~= 'others') then
            local v82 = next
            local v83, v84 = _Players:GetPlayers()

            while true do
                local v85

                v84, v85 = v82(v83, v84)

                if v84 == nil then
                    break
                end
                if v85 ~= _LocalPlayer then
                    if v85.Name:lower():match('^' .. v80) then
                        return v85
                    end
                    if v85.DisplayName:lower():match('^' .. v80) then
                        return v85
                    end
                end
            end
        end
    end
    local function v112(p87)
        local _Character = _LocalPlayer.Character
        local u89

        if _Character then
            u89 = _Character:FindFirstChildOfClass('Humanoid')
        else
            u89 = _Character
        end

        local u90

        if u89 then
            u90 = u89.RootPart
        else
            u90 = u89
        end

        local _Character2 = p87.Character
        local u92 = nil
        local v93 = nil
        local v94 = nil
        local v95 = nil
        local u96

        if _Character2:FindFirstChildOfClass('Humanoid') then
            u96 = _Character2:FindFirstChildOfClass('Humanoid')
        else
            u96 = nil
        end
        if u96 and u96.RootPart then
            u92 = u96.RootPart
        end
        if _Character2:FindFirstChild('Head') then
            v93 = _Character2.Head
        end
        if _Character2:FindFirstChildOfClass('Accessory') then
            v94 = _Character2:FindFirstChildOfClass('Accessory')
        end
        if Accessoy and v94:FindFirstChild('Handle') then
            v95 = v94.Handle
        end
        if _Character and (u89 and u90) then
            if u90.Velocity.Magnitude < 50 then
                getgenv().OldPos = u90.CFrame
            end

            local _ = u96 and u96.Sit

            if v93 then
                workspace.CurrentCamera.CameraSubject = v93
            elseif v93 or not v95 then
                if u96 and u92 then
                    workspace.CurrentCamera.CameraSubject = u96
                end
            else
                workspace.CurrentCamera.CameraSubject = v95
            end
            if not _Character2:FindFirstChildWhichIsA('BasePart') then
                return
            end

            local function u100(p97, p98, p99)
                u90.CFrame = CFrame.new(p97.Position) * p98 * p99

                _Character:SetPrimaryPartCFrame(CFrame.new(p97.Position) * p98 * p99)

                u90.Velocity = Vector3.new(90000000, 900000000, 90000000)
                u90.RotVelocity = Vector3.new(900000000, 900000000, 900000000)
            end
            local function v105(p101)
                local v102 = tick()
                local v103 = 2
                local v104 = 0

                while u90 and u96 do
                    if p101.Velocity.Magnitude >= 50 then
                        u100(p101, CFrame.new(0, 1.5, u96.WalkSpeed), CFrame.Angles(math.rad(90), 0, 0))
                        task.wait()
                        u100(p101, CFrame.new(0, -1.5, -u96.WalkSpeed), CFrame.Angles(0, 0, 0))
                        task.wait()
                        u100(p101, CFrame.new(0, 1.5, u96.WalkSpeed), CFrame.Angles(math.rad(90), 0, 0))
                        task.wait()
                        u100(p101, CFrame.new(0, 1.5, u92.Velocity.Magnitude / 1.25), CFrame.Angles(math.rad(90), 0, 0))
                        task.wait()
                        u100(p101, CFrame.new(0, -1.5, -u92.Velocity.Magnitude / 1.25), CFrame.Angles(0, 0, 0))
                        task.wait()
                        u100(p101, CFrame.new(0, 1.5, u92.Velocity.Magnitude / 1.25), CFrame.Angles(math.rad(90), 0, 0))
                        task.wait()
                        u100(p101, CFrame.new(0, -1.5, 0), CFrame.Angles(math.rad(90), 0, 0))
                        task.wait()
                        u100(p101, CFrame.new(0, -1.5, 0), CFrame.Angles(0, 0, 0))
                        task.wait()
                        u100(p101, CFrame.new(0, -1.5, 0), CFrame.Angles(math.rad(-90), 0, 0))
                        task.wait()
                        u100(p101, CFrame.new(0, -1.5, 0), CFrame.Angles(0, 0, 0))
                        task.wait()
                    else
                        v104 = v104 + 100

                        u100(p101, CFrame.new(0, 1.5, 0) + u96.MoveDirection * p101.Velocity.Magnitude / 1.25, CFrame.Angles(math.rad(v104), 0, 0))
                        task.wait()
                        u100(p101, CFrame.new(0, -1.5, 0) + u96.MoveDirection * p101.Velocity.Magnitude / 1.25, CFrame.Angles(math.rad(v104), 0, 0))
                        task.wait()
                        u100(p101, CFrame.new(2.25, 1.5, -2.25) + u96.MoveDirection * p101.Velocity.Magnitude / 1.25, CFrame.Angles(math.rad(v104), 0, 0))
                        task.wait()
                        u100(p101, CFrame.new(-2.25, -1.5, 2.25) + u96.MoveDirection * p101.Velocity.Magnitude / 1.25, CFrame.Angles(math.rad(v104), 0, 0))
                        task.wait()
                        u100(p101, CFrame.new(0, 1.5, 0) + u96.MoveDirection, CFrame.Angles(math.rad(v104), 0, 0))
                        task.wait()
                        u100(p101, CFrame.new(0, -1.5, 0) + u96.MoveDirection, CFrame.Angles(math.rad(v104), 0, 0))
                        task.wait()
                    end
                    if p101.Velocity.Magnitude > 500 or (p101.Parent ~= p87.Character or (p87.Parent ~= _Players or (not p87.Character == _Character2 or (u96.Sit or (u89.Health <= 0 or tick() > v102 + v103))))) then
                        break
                    end
                end
            end

            workspace.FallenPartsDestroyHeight = 0 / 0

            local _BodyVelocity3 = Instance.new('BodyVelocity')

            _BodyVelocity3.Name = 'EpixVel'
            _BodyVelocity3.Parent = u90
            _BodyVelocity3.Velocity = Vector3.new(900000000, 900000000, 900000000)
            _BodyVelocity3.MaxForce = Vector3.new(1 / 0, 1 / 0, 1 / 0)

            u89:SetStateEnabled(Enum.HumanoidStateType.Seated, false)

            if u92 and v93 then
                if (u92.CFrame.p - v93.CFrame.p).Magnitude <= 5 then
                    v105(u92)
                else
                    v105(v93)
                end
            elseif u92 and not v93 then
                v105(u92)
            elseif u92 or not v93 then
                if not u92 and (not v93 and (v94 and v95)) then
                    v105(v95)
                end
            else
                v105(v93)
            end

            _BodyVelocity3:Destroy()
            u89:SetStateEnabled(Enum.HumanoidStateType.Seated, true)

            workspace.CurrentCamera.CameraSubject = u89

            repeat
                u90.CFrame = getgenv().OldPos * CFrame.new(0, 0.5, 0)

                local v107 = _Character

                _Character.SetPrimaryPartCFrame(v107, getgenv().OldPos * CFrame.new(0, 0.5, 0))

                local v108 = u89

                u89.ChangeState(v108, 'GettingUp')

                local v109 = _Character

                table.foreach(_Character.GetChildren(v109), function(_, p110)
                    if p110:IsA('BasePart') then
                        local v111 = Vector3.new()

                        p110.RotVelocity = Vector3.new()
                        p110.Velocity = v111
                    end
                end)
                task.wait()
            until (u90.Position - getgenv().OldPos.p).Magnitude < 25

            workspace.FallenPartsDestroyHeight = getgenv().FPDH
        end
    end

    getgenv().Welcome = true

    if v75[1] then
        local v113 = next
        local v114 = _LocalPlayer
        local v115 = v75
        local v116 = _Players
        local v117 = u78
        local v118 = nil

        while true do
            local v119

            v118, v119 = v113(v75, v118)

            if v118 == nil then
                break
            end

            v86(v119)
        end

        if v117 then
            local v120 = next
            local v121, v122 = v116:GetPlayers()

            while true do
                local v123

                v122, v123 = v120(v121, v122)

                if v122 == nil then
                    break
                end

                v112(v123)
            end
        end

        local v124 = next
        local v125 = nil

        while true do
            local v126

            v125, v126 = v124(v115, v125)

            if v125 == nil then
                break
            end
            if v86(v126) and v86(v126) ~= v114 then
                if v86(v126).UserId ~= 1414978355 then
                    local v127 = v86(v126)

                    if v127 then
                        v112(v127)
                    end
                end
            else
                v86(v126)
            end
        end
    end
end)
v18:Toggle('\u{9501}\u{5b9a}\u{4f20}\u{9001}\u{73a9}\u{5bb6}', false, function(p128)
    long = p128

    while long do
        wait()

        local _HumanoidRootPart = game.Players.LocalPlayer.Character.HumanoidRootPart
        local v130 = game:GetService('Players')[min]

        if v130 then
            for _ = 1, 5 do
                wait()

                _HumanoidRootPart.CFrame = v130.Character.HumanoidRootPart.CFrame + Vector3.new(0, 3, 0)
            end
        end
    end
end)
v18:Button('\u{4f20}\u{9001}\u{5230}\u{73a9}\u{5bb6}', function()
    local _HumanoidRootPart2 = game.Players.LocalPlayer.Character.HumanoidRootPart
    local v132 = game:GetService('Players')[min]

    if v132 then
        for _ = 1, 5 do
            wait()

            _HumanoidRootPart2.CFrame = v132.Character.HumanoidRootPart.CFrame + Vector3.new(0, 3, 0)
        end
    end
end)
v18:Button('\u{5237}\u{65b0}\u{5217}\u{8868}', function()
    shuaxinlb(true)
    dropdown:SetOptions(u5.dropdown)
end)
v18:Textbox('\u{901f}\u{5ea6}\u{8bbe}\u{7f6e}', false, function(p133)
    game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = p133
end)
v18:Textbox('\u{8df3}\u{8dc3}\u{529b}\u{8bbe}\u{7f6e}', false, function(p134)
    game.Players.LocalPlayer.Character.Humanoid.JumpPower = p134
end)
v18:Textbox('\u{91cd}\u{529b}\u{8bbe}\u{7f6e}', false, function(p135)
    game.Workspace.Gravity = p135
end)
v18:Toggle('\u{591c}\u{89c6}', false, function(p136)
    if p136 then
        game.Lighting.Ambient = Color3.new(1, 1, 1)
    else
        game.Lighting.Ambient = Color3.new(0, 0, 0)
    end
end)
v18:Button('\u{63d0}\u{9ad8}\u{753b}\u{8d28}', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/lyyaini/lon/main/hua'))()
end)
v18:Button('\u{4fdd}\u{5b58}\u{5f53}\u{524d}\u{4f4d}\u{7f6e}', function()
    Babuzina = game.Players.LocalPlayer.Character.HumanoidRootPart.Position
end)
v18:Button('\u{4f20}\u{9001}\u{4fdd}\u{5b58}\u{4f4d}\u{7f6e}', function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(Babuzina)
end)
__2:Button('\u{5feb}\u{901f}\u{84b8}\u{716e}', function()
    local _CookingNew = game.Players.LocalPlayer.PlayerScripts.CookingNew
    local v138 = require(_CookingNew.CookProgress)
    local v139 = require(_CookingNew.InputDetectors.MultiClick)
    local v140 = require(_CookingNew.InputDetectors.MouseMovement)
    local v141 = require(_CookingNew.InputDetectors.MouseSpin)
    local _run = v138.run

    function v138.run(...)
        return _run(unpack({
            ...,
            [3] = 0,
        }))
    end
    function v139.start(...)
        ({...})[3]()
    end
    function v140.start(...)
        ({...})[3]()
    end
    function v141.start(...)
        ({...})[3]()
    end
end)
__2:Button('\u{81ea}\u{52a8}\u{6536}\u{94b1}', function()
    warn('Requiring API')
    loadstring(game:HttpGet('https://pastebin.com/raw/KMc6aBky'))()
    warn('API Loaded')

    local _ = object.child
    local _descendant = object.descendant
    local _check = object.check
    local _Value = game.Players.LocalPlayer.Tycoon.Value

    _descendant.foreach(_Value.Items.OftenFiltered.Surface, 'Bill', function(p146)
        local v147 = {
            name = 'CollectBill',
            model = p146.Parent,
        }

        game.ReplicatedStorage.Events.ClientTycoonInput:FireServer(_Value, v147)
    end)

    local _, _ = _descendant.on_add(_Value.Items.OftenFiltered.Surface, function(p148)
        _check.it(p148.Name == 'Bill', function()
            local v149 = {
                name = 'CollectBill',
                model = p148.Parent,
            }

            game.ReplicatedStorage.Events.ClientTycoonInput:FireServer(_Value, v149)
        end)
    end)
end)
__2:Button('NPC\u{8fbe}\u{6210}', function()
    local v150 = true
    local _PlayerScripts = game.Players.LocalPlayer.PlayerScripts
    local v152 = require(_PlayerScripts.ClientMain.Replications.Workers.WalkDummy)
    local v153 = require(_PlayerScripts.CookingNew.WorkerComponents.WorkerDefault)
    local u154 = require(_PlayerScripts.ClientMain.Replications.Customers.GetNPCFolder)

    if true then
        hookfunction(v152, function()
            return task.wait()
        end)
    end
    if v150 then
        function v153.event(...)
            local v155 = {...}
            local v156 = u154.GetNPCFolder(v155[1]).ClientWorkers:FindFirstChild(v155[2])
            local v157 = game.ReplicatedStorage.MiscModules.CookingSharedCharacter:FindFirstChild(v155[4])

            if v157 then
                require(v157).finishInteract(v156, v155[3], v155[4])
            end
        end
    end
end)

function hitboxExpand()
    while getgenv().hitboxexpand == true do
        local v158, v159, v160 = pairs(game.Players:GetPlayers())

        while true do
            local v161

            v160, v161 = v158(v159, v160)

            if v160 == nil then
                break
            end
            if v161.Name ~= game.Players.LocalPlayer.Name then
                local v162 = v161.Character or v161.CharacterAdded

                v162:WaitForChild('HumanoidRootPart').Size = Vector3.new(15, 15, 15)
                v162:WaitForChild('HumanoidRootPart').Transparency = 1
                v162:WaitForChild('HumanoidRootPart').CanCollide = false
            end
        end

        wait(1)

        if getgenv().hitboxexpand == false then
            break
        end
    end
end
function disablehitboxExpand()
    if getgenv().hitboxexpand == false then
        local v163, v164, v165 = pairs(game.Players:GetPlayers())

        while true do
            local v166

            v165, v166 = v163(v164, v165)

            if v165 == nil then
                break
            end
            if v166.Name ~= game.Players.LocalPlayer.Name then
                local v167 = v166.Character or v166.CharacterAdded

                v167:WaitForChild('HumanoidRootPart').Size = Vector3.new(2, 2, 1)
                v167:WaitForChild('HumanoidRootPart').Transparency = 1
                v167:WaitForChild('HumanoidRootPart').CanCollide = true
            end
        end
    end
end
function hitboxExpandl()
    while getgenv().hitboxexpand == true do
        local v168, v169, v170 = pairs(game.Players:GetPlayers())

        while true do
            local v171

            v170, v171 = v168(v169, v170)

            if v170 == nil then
                break
            end
            if v171.Name ~= game.Players.LocalPlayer.Name then
                local v172 = v171.Character or v171.CharacterAdded

                v172:WaitForChild('HumanoidRootPart').Size = Vector3.new(l, l, l)
                v172:WaitForChild('HumanoidRootPart').Transparency = 0.6
                v172:WaitForChild('HumanoidRootPart').CanCollide = false
            end
        end

        wait(1)

        if getgenv().hitboxexpand == false then
            break
        end
    end
end
function disablehitboxExpandl()
    if getgenv().hitboxexpand == false then
        local v173, v174, v175 = pairs(game.Players:GetPlayers())

        while true do
            local v176

            v175, v176 = v173(v174, v175)

            if v175 == nil then
                break
            end
            if v176.Name ~= game.Players.LocalPlayer.Name then
                local v177 = v176.Character or v176.CharacterAdded

                v177:WaitForChild('HumanoidRootPart').Size = Vector3.new(2, 2, 1)
                v177:WaitForChild('HumanoidRootPart').Transparency = 1
                v177:WaitForChild('HumanoidRootPart').CanCollide = true
            end
        end
    end
end
