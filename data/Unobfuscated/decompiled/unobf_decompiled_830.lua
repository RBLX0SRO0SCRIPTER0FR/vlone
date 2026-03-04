
game:GetService('ReplicatedStorage').JobEvents.AssignPrintJob.OnClientEvent:Connect(function(p1)
    getfenv().printerName = p1
end)
game:GetService('ReplicatedStorage').JobEvents.ClearPrintJob.OnClientEvent:Connect(function(_)
    getfenv().printerName = nil
end)

for _ = 1, 2 do
    pcall(function()
        local v2, v3, v4 = pairs(getgc(true))

        while true do
            local v5

            v4, v5 = v2(v3, v4)

            if v4 == nil then
                break
            end
            if type(v5) == 'table' then
                local v6, v7, v8 = pairs(v5)

                while true do
                    local v9

                    v8, v9 = v6(v7, v8)

                    if v8 == nil then
                        break
                    end
                    if string.find(tostring(v8), 'Detected') and type(v9) == 'function' or string.find(tostring(v8), 'detected') and type(v9) == 'function' then
                        local v10, v11, v12 = pairs(getupvalues(v9))

                        while true do
                            local v13

                            v12, v13 = v10(v11, v12)

                            if v12 == nil then
                                break
                            end

                            print(v12, v13)
                            setupvalue(v9, v12, nil)
                        end
                    end
                end
            end
        end
    end)
end

local v14 = getrawmetatable(game)

setreadonly(v14, false)

local ___namecall = v14.__namecall
local _ = game.Players.LocalPlayer

v14.__namecall = newcclosure(function(p16, ...)
    local v17 = getnamecallmethod()

    getcallingscript()

    if v17 == 'Kick' then
        return coroutine.yield()
    else
        return ___namecall(p16, ...)
    end
end)

warn('Script by Lego Lua')
pcall(function()
    game:GetService('ReplicatedStorage').JobEvents.GenerateQuestion.OnClientEvent:Connect(function(p18, _, p19)
        local v20 = p18:split(' ? ')[1]
        local v21 = v20:split(' ')[1]
        local v22 = v20:split(' ')[3]
        local v23 = v20:split(' ')[2]

        getfenv().answer = v21 + tonumber(v23 .. v22)
        getfenv().answer1 = p19
    end)
end)
game:GetService('Players').LocalPlayer.Idled:connect(function()
    warn('Anti afk ran')
    game:GetService('VirtualUser'):CaptureController()
    game:GetService('VirtualUser'):ClickButton2(Vector2.new())
end)

getfenv().grav = workspace.Gravity

local v24 = loadstring(game:HttpGet('https://raw.githubusercontent.com/Marco8642/science/main/ui%20libs2'))():CreateWindow({
    text = 'Drag Drive Simulator',
})

local function u34()
    local v25, v26, v27 = pairs(workspace.BASEPLATE:GetChildren())
    local v28 = nil

    while true do
        local v29

        v27, v29 = v25(v26, v27)

        if v27 == nil then
            break
        end
        if v29:IsA('BasePart') and v29.Size == Vector3.new(929.5701904296875, 40, 2047.31201171875) then
            v29.CanCollide = false
            v28 = v29
        end
    end

    if not v28 then
        local v30, v31, v32 = pairs(workspace.BASEPLATE:GetChildren())

        while true do
            local v33

            v32, v33 = v30(v31, v32)

            if v32 == nil then
                break
            end
            if v33:IsA('BasePart') then
                v33.CanCollide = false
                v28 = v33
            end
        end
    end

    return v28
end

v24:AddToggle('Auto Farm[Office]', function(p35)
    getfenv().autoan = p35 and true or false

    local _Character = game.Players.LocalPlayer.Character
    local _Computers = workspace.Computers

    local function v44()
        local v38 = _Computers
        local v39, v40, v41 = pairs(v38:GetDescendants())
        local v42 = nil

        while true do
            local v43

            v41, v43 = v39(v40, v41)

            if v41 == nil then
                v43 = v42

                break
            end
            if v43:IsA('Seat') and not v43.Occupant then
                break
            end
        end

        return v43
    end

    local v45, v46, v47 = pairs(workspace.BASEPLATE:GetChildren())

    while true do
        local v48

        v47, v48 = v45(v46, v47)

        if v47 == nil then
            break
        end
        if v48:IsA('BasePart') then
            v48.CanCollide = true
        end
    end

    getfenv().seatedonce = nil
    _Character.Humanoid.Sit = true
    _Character.Humanoid.Sit = false

    if not getfenv().autoan then
        if getfenv().tween then
            getfenv().tween:Cancel()
        end

        local _Character2 = game.Players.LocalPlayer.Character
        local _Humanoid = _Character2.Humanoid

        if replicatesignal then
            replicatesignal(_Humanoid.ServerBreakJoints)
        end

        _Humanoid.Sit = true
        _Humanoid.Sit = false
        _Humanoid.Health = 0

        _Character2:BreakJoints()
    end

    while getfenv().autoan do
        task.wait(0.1)

        local _LocalPlayer = game.Players.LocalPlayer
        local _Character3 = _LocalPlayer.Character
        local v53, v54, v55 = pairs(_Character3:GetDescendants())

        while true do
            local v56

            v55, v56 = v53(v54, v55)

            if v55 == nil then
                break
            end
            if v56.ClassName == 'BillboardGui' then
                v56:Destroy()
            end
        end

        if getfenv().new == nil then
            getfenv().new = Instance.new('Part', workspace)
            getfenv().new.Position = Vector3.new(-5933.39013671875, -10, -229.9861602783203)
            getfenv().new.Anchored = true
            getfenv().new.Size = Vector3.new(10000, 5, 10000)
        end
        if tostring(_LocalPlayer.Team) ~= 'Office Worker' then
            game:GetService('ReplicatedStorage').JobEvents.TeamChangeRequest:FireServer('Office Worker', 11378976, 0, 0, 'Detector')
            task.wait(5)

            repeat
                task.wait()
            until _LocalPlayer.Character ~= nil and (_Character3:FindFirstChild('Humanoid') and _Character3.Humanoid.Health > 1)
        end

        warn(getfenv().answer)

        if getfenv().printerName then
            if getfenv().printerName and workspace.Computers:FindFirstChild(getfenv().printerName) then
                local v57, v58, v59 = pairs(workspace.Computers:FindFirstChild(getfenv().printerName):GetDescendants())

                while true do
                    local v60

                    v59, v60 = v57(v58, v59)

                    if v59 == nil then
                        break
                    end
                    if v60:IsA('ProximityPrompt') and (v60.Enabled and getfenv().printerName) then
                        if v60.Parent and v60.Parent:FindFirstChild('TouchInterest') then
                            v60.Parent:FindFirstChild('TouchInterest'):Destroy()
                        end

                        tick()

                        local v61 = CFrame.new(v60.Parent.CFrame.X, -3.8, v60.Parent.CFrame.Z)
                        local _magnitude = (_Character3.PrimaryPart.Position - v61.Position).magnitude

                        tick()
                        warn(_magnitude / 16)

                        local _TweenService = game:GetService('TweenService')
                        local v64 = TweenInfo.new(_magnitude / 16, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, 0, false, 0)
                        local _CFrameValue = Instance.new('CFrameValue')

                        _CFrameValue.Value = _Character3:GetPrimaryPartCFrame()

                        _CFrameValue.Changed:Connect(function()
                            _Character3:PivotTo(_CFrameValue.Value)

                            _Character3.PrimaryPart.AssemblyLinearVelocity = Vector3.zero
                        end)

                        getfenv().tween = _TweenService:Create(_CFrameValue, v64, {Value = v61})

                        getfenv().tween:Play()

                        repeat
                            task.wait()
                        until getfenv().tween.PlaybackState == Enum.PlaybackState.Cancelled or (getfenv().tween.PlaybackState == Enum.PlaybackState.Completed or getfenv().tween.PlaybackState == Enum.PlaybackState.Paused)

                        task.wait(2)

                        if _LocalPlayer:DistanceFromCharacter(v60.Parent.Position) < 20 then
                            fireproximityprompt(v60)
                        end

                        tick()

                        repeat
                            task.wait()
                        until getfenv().printerName == nil
                    end
                end
            end
        elseif getfenv().answer and getfenv().seatedonce then
            print(getfenv().answer)
            game:GetService('ReplicatedStorage').JobEvents.CorrectAnswer:FireServer(tostring(getfenv().answer), getfenv().answer1)
            game:GetService('ReplicatedStorage').JobEvents.GenerateQuestion:FireServer()

            getfenv().answer = nil
        elseif _Character3.Humanoid.SeatPart == nil and not getfenv().seatedonce then
            local _CFrame = v44().CFrame

            v44().CanCollide = false
            v44().CFrame = _Character3.PrimaryPart.CFrame
            _Character3.Animate.Disabled = true

            repeat
                task.wait()
                v44():Sit(_Character3.Humanoid)
            until _Character3.Humanoid.SeatPart

            getfenv().seat = v44()

            if _Character3.Humanoid.SeatPart then
                getfenv().seatedonce = true

                local v67, v68, v69 = pairs(workspace.Computers:GetDescendants())

                while true do
                    local v70

                    v69, v70 = v67(v68, v69)

                    if v69 == nil then
                        break
                    end
                    if v70.Name == 'TouchInterest' then
                        v70:Destroy()
                    end
                end

                local _Humanoid2 = _Character3.Humanoid

                _Humanoid2.Parent = game
                _Humanoid2.Parent = _Character3
                _Character3.Animate.Disabled = false
                v44().CFrame = _CFrame

                u34()
                _Character3:PivotTo(getfenv().new.CFrame + Vector3.new(0, 5, 0))
            end

            task.wait(2)
        end
    end
end)
