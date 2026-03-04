
local _ScreenGui = Instance.new('ScreenGui')
local _Frame = Instance.new('Frame')
local _TextLabel = Instance.new('TextLabel')
local _TextLabel2 = Instance.new('TextLabel')
local _TextButton = Instance.new('TextButton')
local _TextButton2 = Instance.new('TextButton')
local _TextButton3 = Instance.new('TextButton')
local _TextButton4 = Instance.new('TextButton')
local _TextButton5 = Instance.new('TextButton')
local _TextButton6 = Instance.new('TextButton')
local _TextButton7 = Instance.new('TextButton')
local _TextButton8 = Instance.new('TextButton')
local _TextButton9 = Instance.new('TextButton')

_ScreenGui.Name = 'Main'
_ScreenGui.Parent = game.Players.LocalPlayer:WaitForChild('PlayerGui')
_ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
_ScreenGui.ResetOnSpawn = false
_Frame.Parent = _ScreenGui
_Frame.BackgroundColor3 = Color3.fromRGB(27, 27, 27)
_Frame.BorderColor3 = Color3.fromRGB(0, 0, 0)
_Frame.BorderSizePixel = 0
_Frame.Position = UDim2.new(0.401913881, 0, 0.368090451, 0)
_Frame.Size = UDim2.new(0.335725665, 0, 0.322864324, 0)
_TextLabel.Parent = _Frame
_TextLabel.BackgroundColor3 = Color3.fromRGB(48, 48, 48)
_TextLabel.BorderColor3 = Color3.fromRGB(48, 48, 48)
_TextLabel.BorderSizePixel = 0
_TextLabel.Size = UDim2.new(1, 0, 0.194552526, 0)
_TextLabel.Font = Enum.Font.SourceSansBold
_TextLabel.Text = 'Build Ur Base'
_TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel.TextSize = 38
_TextLabel.TextStrokeColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel.TextWrapped = true
_TextLabel2.Parent = _Frame
_TextLabel2.BackgroundColor3 = Color3.fromRGB(48, 48, 48)
_TextLabel2.BorderColor3 = Color3.fromRGB(48, 48, 48)
_TextLabel2.BorderSizePixel = 0
_TextLabel2.Position = UDim2.new(0.00237529702, 0, 0.863813221, 0)
_TextLabel2.Size = UDim2.new(0.997624695, 0, 0.136186764, 0)
_TextLabel2.Font = Enum.Font.SourceSansBold
_TextLabel2.Text = 'Youtube: Apocc'
_TextLabel2.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel2.TextSize = 33
_TextLabel2.TextStrokeColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel2.TextWrapped = true
_TextButton.Name = '2'
_TextButton.Parent = _Frame
_TextButton.BackgroundColor3 = Color3.fromRGB(48, 48, 48)
_TextButton.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextButton.Position = UDim2.new(0.0641330183, 0, 0.638132274, 0)
_TextButton.Size = UDim2.new(0.453681707, 0, 0.155642018, 0)
_TextButton.Font = Enum.Font.SourceSansBold
_TextButton.Text = 'Auto Shoot / Swing'
_TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton.TextSize = 25
_TextButton.TextStrokeTransparency = 0
_TextButton.TextWrapped = true
_TextButton2.Name = '3'
_TextButton2.Parent = _Frame
_TextButton2.BackgroundColor3 = Color3.fromRGB(48, 48, 48)
_TextButton2.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextButton2.Position = UDim2.new(0.0641330183, 0, 0.447470814, 0)
_TextButton2.Size = UDim2.new(0.453681707, 0, 0.155642018, 0)
_TextButton2.Font = Enum.Font.SourceSansBold
_TextButton2.Text = 'Auto Bring Enemy'
_TextButton2.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton2.TextSize = 26
_TextButton2.TextStrokeTransparency = 0
_TextButton2.TextWrapped = true
_TextButton3.Name = '1'
_TextButton3.Parent = _Frame
_TextButton3.BackgroundColor3 = Color3.fromRGB(48, 48, 48)
_TextButton3.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextButton3.Position = UDim2.new(0.0641330183, 0, 0.252918273, 0)
_TextButton3.Size = UDim2.new(0.453681707, 0, 0.155642018, 0)
_TextButton3.Font = Enum.Font.SourceSansBold
_TextButton3.Text = 'Auto Farm'
_TextButton3.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton3.TextScaled = true
_TextButton3.TextSize = 14
_TextButton3.TextStrokeTransparency = 0
_TextButton3.TextWrapped = true
_TextButton4.Name = 'AutoFarmOn'
_TextButton4.Parent = _Frame
_TextButton4.BackgroundColor3 = Color3.fromRGB(48, 48, 48)
_TextButton4.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextButton4.Position = UDim2.new(0.586698353, 0, 0.252918273, 0)
_TextButton4.Size = UDim2.new(0.166270778, 0, 0.155642018, 0)
_TextButton4.Font = Enum.Font.SourceSansBold
_TextButton4.Text = 'ON'
_TextButton4.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton4.TextScaled = true
_TextButton4.TextSize = 14
_TextButton4.TextStrokeTransparency = 0
_TextButton4.TextWrapped = true

_TextButton4.MouseButton1Click:Connect(function()
    _G.ToggleLaunch = true

    task.spawn(function()
        while task.wait(0.1) do
            if _G.ToggleLaunch then
                local _TextLabel3 = game:GetService('Players').LocalPlayer.PlayerGui.Game.HUD.InRound.Top.Top.Buttons.Battle.TextButton.Background.TextLabel

                if _TextLabel3 and _TextLabel3.Text == 'Fight' then
                    local v15, v16 = pcall(function()
                        game:GetService('ReplicatedStorage'):WaitForChild('Remotes'):WaitForChild('Functions'):WaitForChild('LaunchVehicle'):InvokeServer()
                    end)

                    if not v15 then
                        warn('Failed to fire LaunchVehicle: ' .. tostring(v16))
                    end
                end
            end
        end
    end)
end)

_TextButton5.Name = 'AutoShootOn'
_TextButton5.Parent = _Frame
_TextButton5.BackgroundColor3 = Color3.fromRGB(48, 48, 48)
_TextButton5.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextButton5.Position = UDim2.new(0.586698353, 0, 0.638132274, 0)
_TextButton5.Size = UDim2.new(0.166270778, 0, 0.155642018, 0)
_TextButton5.Font = Enum.Font.SourceSansBold
_TextButton5.Text = 'ON'
_TextButton5.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton5.TextScaled = true
_TextButton5.TextSize = 25
_TextButton5.TextStrokeTransparency = 0
_TextButton5.TextWrapped = true

_TextButton5.MouseButton1Click:Connect(function()
    _G.ToggleTool = true

    task.spawn(function()
        while task.wait(0.2) do
            local v17 = {
                _G.ToggleTool,
            }

            game:GetService('ReplicatedStorage'):WaitForChild('Remotes'):WaitForChild('Events'):WaitForChild('ToolState'):FireServer(unpack(v17))
        end
    end)
end)

_TextButton6.Name = 'AutoBringEnemyOn'
_TextButton6.Parent = _Frame
_TextButton6.BackgroundColor3 = Color3.fromRGB(48, 48, 48)
_TextButton6.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextButton6.Position = UDim2.new(0.586698353, 0, 0.447470814, 0)
_TextButton6.Size = UDim2.new(0.166270778, 0, 0.155642018, 0)
_TextButton6.Font = Enum.Font.SourceSansBold
_TextButton6.Text = 'ON'
_TextButton6.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton6.TextScaled = true
_TextButton6.TextSize = 26
_TextButton6.TextStrokeTransparency = 0
_TextButton6.TextWrapped = true

_TextButton6.MouseButton1Click:Connect(function()
    _G.BringEnemies = true

    local function u24()
        local _Plots = workspace:FindFirstChild('Plots')

        if not _Plots then
            warn('No Plots folder found')

            return nil
        end

        local _LocalPlayer = game.Players.LocalPlayer

        for v20 = 1, 6 do
            local v21 = _Plots:FindFirstChild(tostring(v20))

            if v21 then
                if v21:FindFirstChild('PlotSign') then
                    local _Gui = v21.PlotSign:FindFirstChild('Gui')

                    if _Gui then
                        if _Gui:FindFirstChild('Title') then
                            local _Text = _Gui.Title.Text

                            print('Plot ' .. v20 .. ' sign text: ' .. _Text)

                            if string.find(_Text, _LocalPlayer.Name) then
                                print('MATCH FOUND! Plot = ' .. v20)

                                return v21
                            end
                        end
                    end
                end
            end
        end

        warn('No plot matched your name')

        return nil
    end

    task.spawn(function()
        while task.wait(0.1) and _G.BringEnemies do
            local v25 = u24()
            local v26 = v25 and v25:FindFirstChild('Enemies')

            if v26 then
                local _LocalPlayer2 = game.Players.LocalPlayer
                local v28 = workspace:FindFirstChild(_LocalPlayer2.Name)

                if v28 and v28:FindFirstChild('HumanoidRootPart') then
                    local v29, v30, v31 = ipairs(v26:GetChildren())

                    while true do
                        local v32

                        v31, v32 = v29(v30, v31)

                        if v31 == nil then
                            break
                        end
                        if v32:IsA('Model') and v32:FindFirstChild('HumanoidRootPart') then
                            local v33 = v28.HumanoidRootPart.CFrame.LookVector * 4

                            v32:PivotTo(CFrame.new(v28.HumanoidRootPart.Position + v33))
                        end
                    end
                end
            end
        end
    end)
end)

_TextButton7.Name = 'AutoFarmOff'
_TextButton7.Parent = _Frame
_TextButton7.BackgroundColor3 = Color3.fromRGB(48, 48, 48)
_TextButton7.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextButton7.Position = UDim2.new(0.786223292, 0, 0.252918273, 0)
_TextButton7.Size = UDim2.new(0.166270778, 0, 0.155642018, 0)
_TextButton7.Font = Enum.Font.SourceSansBold
_TextButton7.Text = 'OFF'
_TextButton7.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton7.TextScaled = true
_TextButton7.TextSize = 14
_TextButton7.TextStrokeTransparency = 0
_TextButton7.TextWrapped = true

_TextButton7.MouseButton1Click:Connect(function()
    _G.ToggleLaunch = false

    task.spawn(function()
        while task.wait(0.1) do
            if _G.ToggleLaunch then
                local _TextLabel4 = game:GetService('Players').LocalPlayer.PlayerGui.Game.HUD.InRound.Top.Top.Buttons.Battle.TextButton.Background.TextLabel

                if _TextLabel4 and _TextLabel4.Text == 'Fight' then
                    local v35, v36 = pcall(function()
                        game:GetService('ReplicatedStorage'):WaitForChild('Remotes'):WaitForChild('Functions'):WaitForChild('LaunchVehicle'):InvokeServer()
                    end)

                    if not v35 then
                        warn('Failed to fire LaunchVehicle: ' .. tostring(v36))
                    end
                end
            end
        end
    end)
end)

_TextButton8.Name = 'AutoShootOff'
_TextButton8.Parent = _Frame
_TextButton8.BackgroundColor3 = Color3.fromRGB(48, 48, 48)
_TextButton8.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextButton8.Position = UDim2.new(0.786223292, 0, 0.638132274, 0)
_TextButton8.Size = UDim2.new(0.166270778, 0, 0.155642018, 0)
_TextButton8.Font = Enum.Font.SourceSansBold
_TextButton8.Text = 'OFF'
_TextButton8.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton8.TextScaled = true
_TextButton8.TextSize = 25
_TextButton8.TextStrokeTransparency = 0
_TextButton8.TextWrapped = true

_TextButton8.MouseButton1Click:Connect(function()
    _G.ToggleTool = false

    task.spawn(function()
        while task.wait(0.2) do
            local v37 = {
                _G.ToggleTool,
            }

            game:GetService('ReplicatedStorage'):WaitForChild('Remotes'):WaitForChild('Events'):WaitForChild('ToolState'):FireServer(unpack(v37))
        end
    end)
end)

_TextButton9.Name = 'AutoBringEnemyOff'
_TextButton9.Parent = _Frame
_TextButton9.BackgroundColor3 = Color3.fromRGB(48, 48, 48)
_TextButton9.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextButton9.Position = UDim2.new(0.786223292, 0, 0.447470814, 0)
_TextButton9.Size = UDim2.new(0.166270778, 0, 0.155642018, 0)
_TextButton9.Font = Enum.Font.SourceSansBold
_TextButton9.Text = 'OFF'
_TextButton9.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton9.TextScaled = true
_TextButton9.TextSize = 26
_TextButton9.TextStrokeTransparency = 0
_TextButton9.TextWrapped = true

_TextButton9.MouseButton1Click:Connect(function()
    _G.BringEnemies = false

    local function u44()
        local _Plots2 = workspace:FindFirstChild('Plots')

        if not _Plots2 then
            warn('No Plots folder found')

            return nil
        end

        local _LocalPlayer3 = game.Players.LocalPlayer

        for v40 = 1, 6 do
            local v41 = _Plots2:FindFirstChild(tostring(v40))

            if v41 then
                if v41:FindFirstChild('PlotSign') then
                    local _Gui2 = v41.PlotSign:FindFirstChild('Gui')

                    if _Gui2 then
                        if _Gui2:FindFirstChild('Title') then
                            local _Text2 = _Gui2.Title.Text

                            print('Plot ' .. v40 .. ' sign text: ' .. _Text2)

                            if string.find(_Text2, _LocalPlayer3.Name) then
                                print('MATCH FOUND! Plot = ' .. v40)

                                return v41
                            end
                        end
                    end
                end
            end
        end

        warn('No plot matched your name')

        return nil
    end

    task.spawn(function()
        while task.wait(0.1) and _G.BringEnemies do
            local v45 = u44()
            local v46 = v45 and v45:FindFirstChild('Enemies')

            if v46 then
                local _LocalPlayer4 = game.Players.LocalPlayer
                local v48 = workspace:FindFirstChild(_LocalPlayer4.Name)

                if v48 and v48:FindFirstChild('HumanoidRootPart') then
                    local v49, v50, v51 = ipairs(v46:GetChildren())

                    while true do
                        local v52

                        v51, v52 = v49(v50, v51)

                        if v51 == nil then
                            break
                        end
                        if v52:IsA('Model') and v52:FindFirstChild('HumanoidRootPart') then
                            local v53 = v48.HumanoidRootPart.CFrame.LookVector * 4

                            v52:PivotTo(CFrame.new(v48.HumanoidRootPart.Position + v53))
                        end
                    end
                end
            end
        end
    end)
end)

local function v67()
    local _LocalScript = Instance.new('LocalScript', _Frame)
    local _UserInputService = game:GetService('UserInputService')
    local _Parent = _LocalScript.Parent
    local u57 = nil
    local u58 = 0.25
    local u59 = nil
    local u60 = nil

    local function u64(p61)
        local v62 = p61.Position - u59
        local v63 = UDim2.new(u60.X.Scale, u60.X.Offset + v62.X, u60.Y.Scale, u60.Y.Offset + v62.Y)

        game:GetService('TweenService'):Create(_Parent, TweenInfo.new(u58), {Position = v63}):Play()
    end

    _Parent.InputBegan:Connect(function(p65)
        if p65.UserInputType == Enum.UserInputType.MouseButton1 or p65.UserInputType == Enum.UserInputType.Touch then
            u57 = true
            u59 = p65.Position
            u60 = _Parent.Position

            p65.Changed:Connect(function()
                if p65.UserInputState == Enum.UserInputState.End then
                    u57 = false
                end
            end)
        end
    end)
    _UserInputService.InputChanged:Connect(function(p66)
        if (p66.UserInputType == Enum.UserInputType.MouseMovement or p66.UserInputType == Enum.UserInputType.Touch) and u57 then
            u64(p66)
        end
    end)
end

coroutine.wrap(v67)()
