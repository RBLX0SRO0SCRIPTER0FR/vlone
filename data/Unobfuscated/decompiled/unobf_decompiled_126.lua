
local _Main = loadstring(game:HttpGet('https://raw.githubusercontent.com/bloodball/-back-ups-for-libs/main/wall%20v3'))():CreateWindow('Dev - mxkxkks'):CreateFolder('Main')

_Main:Button('Aimbot', function()
    getgenv().config = {
        Time = 0.045,
        Size = 0.9,
    }

    local _UserInputService = game:GetService('UserInputService')

    game:GetService('TweenService')

    local _LocalPlayer = game:GetService('Players').LocalPlayer
    local _Bar = _LocalPlayer.PlayerGui.Visual.Shooting.Bar

    _UserInputService.InputBegan:Connect(function(p5, p6)
        if not p6 then
            if p5.KeyCode == Enum.KeyCode.E and _LocalPlayer.Character:FindFirstChild('Basketball') then
                while _UserInputService:IsKeyDown(Enum.KeyCode.E) do
                    _Bar:GetPropertyChangedSignal('Size'):Connect(function()
                        if _Bar.Size.Y.Scale > getgenv().config.Size then
                            _Bar:TweenSize(UDim2.new(1, 0, 1, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Linear, getgenv().config.Time, true)
                            task.wait()

                            _Bar.Size = UDim2.new(1, 0, 1, 0)
                        end
                    end)
                    task.wait()
                end
            end
        end
    end)
end)
_Main:Button('Auto Gaurd [F]', function()
    local _UserInputService2 = game:GetService('UserInputService')
    local _Players = game:GetService('Players')
    local _LocalPlayer2 = _Players.LocalPlayer
    local u10 = _LocalPlayer2.Character or _LocalPlayer2.CharacterAdded:Wait()
    local v11 = u10
    local u12 = u10.WaitForChild(v11, 'Humanoid')
    local u13 = false
    local u14 = 1

    local function u23()
        local _huge = math.huge
        local v16 = _Players
        local v17, v18, v19 = ipairs(v16:GetPlayers())
        local v20 = nil

        while true do
            local v21

            v19, v21 = v17(v18, v19)

            if v19 == nil then
                break
            end
            if v21 ~= _LocalPlayer2 and v21.Character and v21.Character:FindFirstChild('HumanoidRootPart') then
                local _Magnitude = (v21.Character.HumanoidRootPart.Position - u10.HumanoidRootPart.Position).Magnitude

                if _Magnitude < _huge then
                    v20 = v21
                    _huge = _Magnitude
                end
            end
        end

        return v20
    end
    local function u25()
        local v24 = u23()

        if v24 then
            u12:MoveTo(v24.Character.HumanoidRootPart.Position)

            u13 = true
        end
    end
    local function u26()
        u12:MoveTo(u10.HumanoidRootPart.Position)

        u13 = false
    end

    game:GetService('RunService').Heartbeat:Connect(function()
        if u13 then
            local v27 = u23()

            if v27 then
                local _Position = v27.Character.HumanoidRootPart.Position

                u12:MoveTo(_Position - (_Position - u10.HumanoidRootPart.Position).Unit * u14)
            else
                u26()
            end
        end
    end)
    _UserInputService2.InputBegan:Connect(function(p29, p30)
        if not p30 and p29.KeyCode == Enum.KeyCode.F then
            u25()
        end
    end)
    _UserInputService2.InputEnded:Connect(function(p31, p32)
        if not p32 and p31.KeyCode == Enum.KeyCode.F then
            u26()
        end
    end)
end)
_Main:Button('Shot Glide [Hold E]', function()
    local _LocalPlayer3 = game.Players.LocalPlayer
    local _E = Enum.KeyCode.E
    local u35 = Vector3.new(0, 0, 0.7)
    local u36 = false

    local function u37()
        while u36 do
            _LocalPlayer3.Character.HumanoidRootPart.CFrame = _LocalPlayer3.Character.HumanoidRootPart.CFrame * CFrame.new(u35)

            wait(0)
        end
    end
    local function v39(p38)
        if p38.KeyCode == _E then
            u36 = true

            u37()
        end
    end
    local function v41(p40)
        if p40.KeyCode == _E then
            u36 = false
        end
    end

    game:GetService('UserInputService').InputBegan:Connect(v39)
    game:GetService('UserInputService').InputEnded:Connect(v41)
end)
_Main:Button('Stepback Glide [Hold X]', function()
    local _LocalPlayer4 = game.Players.LocalPlayer
    local _X = Enum.KeyCode.X
    local u44 = Vector3.new(0, 0, 0.8)
    local u45 = false

    local function u46()
        while u45 do
            _LocalPlayer4.Character.HumanoidRootPart.CFrame = _LocalPlayer4.Character.HumanoidRootPart.CFrame * CFrame.new(u44)

            wait(0)
        end
    end
    local function v48(p47)
        if p47.KeyCode == _X then
            u45 = true

            u46()
        end
    end
    local function v50(p49)
        if p49.KeyCode == _X then
            u45 = false
        end
    end

    game:GetService('UserInputService').InputBegan:Connect(v48)
    game:GetService('UserInputService').InputEnded:Connect(v50)
end)
_Main:Button('Hesi Glide [Hold C]', function()
    local _LocalPlayer5 = game.Players.LocalPlayer
    local _C = Enum.KeyCode.C
    local u53 = Vector3.new(0.6, 0, 0)
    local u54 = false

    local function u55()
        while u54 do
            _LocalPlayer5.Character.HumanoidRootPart.CFrame = _LocalPlayer5.Character.HumanoidRootPart.CFrame * CFrame.new(u53)

            wait(0)
        end
    end
    local function v57(p56)
        if p56.KeyCode == _C then
            u54 = true

            u55()
        end
    end
    local function v59(p58)
        if p58.KeyCode == _C then
            u54 = false
        end
    end

    game:GetService('UserInputService').InputBegan:Connect(v57)
    game:GetService('UserInputService').InputEnded:Connect(v59)
end)
_Main:Button('Cross Glide [Hold Z]', function()
    local _LocalPlayer6 = game.Players.LocalPlayer
    local _Z = Enum.KeyCode.Z
    local u62 = Vector3.new(-0.6, 0, 0)
    local u63 = false

    local function u64()
        while u63 do
            _LocalPlayer6.Character.HumanoidRootPart.CFrame = _LocalPlayer6.Character.HumanoidRootPart.CFrame * CFrame.new(u62)

            wait(0)
        end
    end
    local function v66(p65)
        if p65.KeyCode == _Z then
            u63 = true

            u64()
        end
    end
    local function v68(p67)
        if p67.KeyCode == _Z then
            u63 = false
        end
    end

    game:GetService('UserInputService').InputBegan:Connect(v66)
    game:GetService('UserInputService').InputEnded:Connect(v68)
end)
_Main:Button('Contact Indicator', function()
    local _Players2 = game:GetService('Players')
    local _LocalPlayer7 = _Players2.LocalPlayer

    local function v93()
        local _Character = _LocalPlayer7.Character

        if not _Character then
            return
        end

        local _Position2 = _Character.HumanoidRootPart.Position
        local v73, v74, v75 = ipairs(_LocalPlayer7.Character:GetChildren())
        local v76 = false

        while true do
            local v77

            v75, v77 = v73(v74, v75)

            if v75 == nil then
                break
            end
            if v77.Name == 'Basketball' then
                v76 = true

                break
            end
        end

        if v76 then
            local v78 = _Players2
            local v79, v80, v81 = ipairs(v78:GetPlayers())

            while true do
                local v82

                v81, v82 = v79(v80, v81)

                if v81 == nil then
                    break
                end
                if v82 ~= _LocalPlayer7 then
                    local _Character2 = v82.Character

                    if _Character2 then
                        if (_Character2.HumanoidRootPart.Position - _Position2).Magnitude > 15 then
                            local _Highlight = _Character2:FindFirstChild('Highlight')

                            if _Highlight then
                                _Highlight:Destroy()
                            end
                        else
                            local _Highlight2 = _Character2:FindFirstChild('Highlight')

                            if not _Highlight2 then
                                _Highlight2 = Instance.new('Highlight')
                                _Highlight2.Parent = _Character2
                            end

                            _Highlight2.FillColor = Color3.new(1, 0, 0)
                        end
                    end
                end
            end
        else
            local v86 = _Players2
            local v87, v88, v89 = ipairs(v86:GetPlayers())

            while true do
                local v90

                v89, v90 = v87(v88, v89)

                if v89 == nil then
                    break
                end

                local _Character3 = v90.Character

                if _Character3 then
                    local _Highlight3 = _Character3:FindFirstChild('Highlight')

                    if _Highlight3 then
                        _Highlight3:Destroy()
                    end
                end
            end
        end
    end

    while true do
        v93()
        wait(0.1)
    end
end)
