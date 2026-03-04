
local _ScreenGui = Instance.new('ScreenGui')
local _Frame = Instance.new('Frame')
local _TextLabel = Instance.new('TextLabel')
local _TextButton = Instance.new('TextButton')
local _TextButton2 = Instance.new('TextButton')
local _TextButton3 = Instance.new('TextButton')
local _TextButton4 = Instance.new('TextButton')
local _TextButton5 = Instance.new('TextButton')

_ScreenGui.Parent = game.Players.LocalPlayer:WaitForChild('PlayerGui')
_ScreenGui.Name = 'WindAutofarm'
_Frame.Parent = _ScreenGui
_Frame.Size = UDim2.new(0, 250, 0, 350)
_Frame.Position = UDim2.new(0, 10, 0, 10)
_Frame.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
_Frame.BorderSizePixel = 2
_Frame.BorderColor3 = Color3.fromRGB(0, 100, 255)
_Frame.Active = true
_Frame.Draggable = true
_TextLabel.Parent = _Frame
_TextLabel.Size = UDim2.new(1, 0, 0, 40)
_TextLabel.Position = UDim2.new(0, 0, 0, 0)
_TextLabel.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
_TextLabel.Text = 'w1nd - auto farm'
_TextLabel.TextColor3 = Color3.fromRGB(0, 150, 255)
_TextLabel.TextScaled = true
_TextLabel.Font = Enum.Font.GothamBold
_TextButton.Parent = _Frame
_TextButton.Size = UDim2.new(0.8, 0, 0, 50)
_TextButton.Position = UDim2.new(0.1, 0, 0.12, 0)
_TextButton.BackgroundColor3 = Color3.fromRGB(40, 40, 60)
_TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton.Text = 'Pineapple_Canned Autofarm'
_TextButton.TextScaled = true
_TextButton2.Parent = _Frame
_TextButton2.Size = UDim2.new(0.8, 0, 0, 50)
_TextButton2.Position = UDim2.new(0.1, 0, 0.28, 0)
_TextButton2.BackgroundColor3 = Color3.fromRGB(40, 40, 60)
_TextButton2.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton2.Text = 'Bloxy_Cola Autofarm'
_TextButton2.TextScaled = true
_TextButton3.Parent = _Frame
_TextButton3.Size = UDim2.new(0.8, 0, 0, 50)
_TextButton3.Position = UDim2.new(0.1, 0, 0.44, 0)
_TextButton3.BackgroundColor3 = Color3.fromRGB(40, 40, 60)
_TextButton3.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton3.Text = 'Bloxaide Autofarm'
_TextButton3.TextScaled = true
_TextButton4.Parent = _Frame
_TextButton4.Size = UDim2.new(0.8, 0, 0, 50)
_TextButton4.Position = UDim2.new(0.1, 0, 0.6, 0)
_TextButton4.BackgroundColor3 = Color3.fromRGB(40, 40, 60)
_TextButton4.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton4.Text = 'Witches Brew Autofarm'
_TextButton4.TextScaled = true
_TextButton5.Parent = _Frame
_TextButton5.Size = UDim2.new(0.8, 0, 0, 50)
_TextButton5.Position = UDim2.new(0.1, 0, 0.76, 0)
_TextButton5.BackgroundColor3 = Color3.fromRGB(40, 40, 60)
_TextButton5.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton5.Text = 'Fireworks Box Autofarm'
_TextButton5.TextScaled = true

_TextButton.MouseButton1Click:Connect(function()
    local _ScreenGui2 = Instance.new('ScreenGui')
    local _Frame2 = Instance.new('Frame')
    local _TextBox = Instance.new('TextBox')
    local _TextLabel2 = Instance.new('TextLabel')
    local _TextButton6 = Instance.new('TextButton')
    local _TextButton7 = Instance.new('TextButton')
    local _TextButton8 = Instance.new('TextButton')

    _ScreenGui2.Parent = game.Players.LocalPlayer:WaitForChild('PlayerGui')
    _ScreenGui2.Name = 'PineappleBuyer'
    _Frame2.Parent = _ScreenGui2
    _Frame2.Size = UDim2.new(0, 300, 0, 200)
    _Frame2.Position = UDim2.new(0.5, -150, 0.5, -100)
    _Frame2.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    _Frame2.Active = true
    _Frame2.Draggable = true
    _TextLabel2.Parent = _Frame2
    _TextLabel2.Size = UDim2.new(1, 0, 0, 40)
    _TextLabel2.Position = UDim2.new(0, 0, 0, 0)
    _TextLabel2.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    _TextLabel2.Text = 'How many Canned Pineapples?'
    _TextLabel2.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextLabel2.TextScaled = true
    _TextBox.Parent = _Frame2
    _TextBox.Size = UDim2.new(0.8, 0, 0, 40)
    _TextBox.Position = UDim2.new(0.1, 0, 0.2, 0)
    _TextBox.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
    _TextBox.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextBox.Text = '1'
    _TextBox.TextScaled = true
    _TextBox.PlaceholderText = 'Enter amount'
    _TextButton6.Parent = _Frame2
    _TextButton6.Size = UDim2.new(0.8, 0, 0, 40)
    _TextButton6.Position = UDim2.new(0.1, 0, 0.45, 0)
    _TextButton6.BackgroundColor3 = Color3.fromRGB(0, 100, 0)
    _TextButton6.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextButton6.Text = 'START AUTOFARM'
    _TextButton6.TextScaled = true
    _TextButton7.Parent = _Frame2
    _TextButton7.Size = UDim2.new(0.8, 0, 0, 40)
    _TextButton7.Position = UDim2.new(0.1, 0, 0.75, 0)
    _TextButton7.BackgroundColor3 = Color3.fromRGB(150, 0, 0)
    _TextButton7.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextButton7.Text = 'STOP AUTOFARM'
    _TextButton7.TextScaled = true
    _TextButton7.Visible = false
    _TextButton8.Parent = _Frame2
    _TextButton8.Size = UDim2.new(0, 30, 0, 30)
    _TextButton8.Position = UDim2.new(1, -35, 0, 5)
    _TextButton8.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
    _TextButton8.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextButton8.Text = 'X'
    _TextButton8.TextScaled = true

    local u16 = false

    _TextButton8.MouseButton1Click:Connect(function()
        _ScreenGui2:Destroy()
    end)
    _TextButton6.MouseButton1Click:Connect(function()
        if not u16 then
            local u17 = tonumber(_TextBox.Text) or 1

            if u17 > 0 then
                u16 = true
                _TextButton6.Text = 'AUTOFARM RUNNING...'
                _TextButton6.BackgroundColor3 = Color3.fromRGB(100, 100, 0)
                _TextButton7.Visible = true

                spawn(function()
                    while u16 do
                        _TextButton6.Text = 'BUYING PHASE...'

                        for v18 = 1, u17 do
                            if not u16 then
                                break
                            end
                            if game.Players.LocalPlayer.Character then
                                if game.Players.LocalPlayer.Character:FindFirstChild('HumanoidRootPart') then
                                    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = workspace.Game.Script.Shops.RoMart.Sellable07.Can.CFrame

                                    wait(0.5)
                                    game:GetService('VirtualInputManager'):SendKeyEvent(true, 'E', false, game)
                                    wait(2)
                                    game:GetService('VirtualInputManager'):SendKeyEvent(false, 'E', false, game)
                                    wait(0.01)

                                    _TextButton6.Text = 'BOUGHT ' .. v18 .. '/' .. u17
                                end
                            end
                        end

                        if not u16 then
                            break
                        end

                        _TextButton6.Text = 'WAITING 90 SECONDS...'

                        wait(90)

                        if not u16 then
                            break
                        end

                        _TextButton6.Text = 'SELLING PHASE...'

                        for v19 = 1, u17 do
                            if not u16 then
                                break
                            end

                            local v20 = {
                                buffer.fromstring('!\5Legal\nSellable07'),
                            }

                            game:GetService('ReplicatedStorage'):WaitForChild('Shared'):WaitForChild('Util'):WaitForChild('Packet'):WaitForChild('RemoteEvent'):FireServer(unpack(v20))

                            _TextButton6.Text = 'SOLD ' .. v19 .. '/' .. u17

                            wait(0.5)
                        end

                        if u16 then
                            _TextButton6.Text = 'LOOP COMPLETED - RESTARTING...'

                            wait(2)
                        end
                    end
                end)
            end
        end
    end)
    _TextButton7.MouseButton1Click:Connect(function()
        u16 = false
        _TextButton6.Text = 'START AUTOFARM'
        _TextButton6.BackgroundColor3 = Color3.fromRGB(0, 100, 0)
        _TextButton7.Visible = false
    end)
end)
_TextButton2.MouseButton1Click:Connect(function()
    local _ScreenGui3 = Instance.new('ScreenGui')
    local _Frame3 = Instance.new('Frame')
    local _TextBox2 = Instance.new('TextBox')
    local _TextLabel3 = Instance.new('TextLabel')
    local _TextButton9 = Instance.new('TextButton')
    local _TextButton10 = Instance.new('TextButton')
    local _TextButton11 = Instance.new('TextButton')

    _ScreenGui3.Parent = game.Players.LocalPlayer:WaitForChild('PlayerGui')
    _ScreenGui3.Name = 'ColaBuyer'
    _Frame3.Parent = _ScreenGui3
    _Frame3.Size = UDim2.new(0, 300, 0, 200)
    _Frame3.Position = UDim2.new(0.5, -150, 0.5, -100)
    _Frame3.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    _Frame3.Active = true
    _Frame3.Draggable = true
    _TextLabel3.Parent = _Frame3
    _TextLabel3.Size = UDim2.new(1, 0, 0, 40)
    _TextLabel3.Position = UDim2.new(0, 0, 0, 0)
    _TextLabel3.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    _TextLabel3.Text = 'How many Bloxy Colas?'
    _TextLabel3.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextLabel3.TextScaled = true
    _TextBox2.Parent = _Frame3
    _TextBox2.Size = UDim2.new(0.8, 0, 0, 40)
    _TextBox2.Position = UDim2.new(0.1, 0, 0.2, 0)
    _TextBox2.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
    _TextBox2.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextBox2.Text = '1'
    _TextBox2.TextScaled = true
    _TextBox2.PlaceholderText = 'Enter amount'
    _TextButton9.Parent = _Frame3
    _TextButton9.Size = UDim2.new(0.8, 0, 0, 40)
    _TextButton9.Position = UDim2.new(0.1, 0, 0.45, 0)
    _TextButton9.BackgroundColor3 = Color3.fromRGB(0, 100, 0)
    _TextButton9.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextButton9.Text = 'START AUTOFARM'
    _TextButton9.TextScaled = true
    _TextButton10.Parent = _Frame3
    _TextButton10.Size = UDim2.new(0.8, 0, 0, 40)
    _TextButton10.Position = UDim2.new(0.1, 0, 0.75, 0)
    _TextButton10.BackgroundColor3 = Color3.fromRGB(150, 0, 0)
    _TextButton10.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextButton10.Text = 'STOP AUTOFARM'
    _TextButton10.TextScaled = true
    _TextButton10.Visible = false
    _TextButton11.Parent = _Frame3
    _TextButton11.Size = UDim2.new(0, 30, 0, 30)
    _TextButton11.Position = UDim2.new(1, -35, 0, 5)
    _TextButton11.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
    _TextButton11.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextButton11.Text = 'X'
    _TextButton11.TextScaled = true

    local u28 = false

    _TextButton11.MouseButton1Click:Connect(function()
        _ScreenGui3:Destroy()
    end)
    _TextButton9.MouseButton1Click:Connect(function()
        if not u28 then
            local u29 = tonumber(_TextBox2.Text) or 1

            if u29 > 0 then
                u28 = true
                _TextButton9.Text = 'AUTOFARM RUNNING...'
                _TextButton9.BackgroundColor3 = Color3.fromRGB(100, 100, 0)
                _TextButton10.Visible = true

                spawn(function()
                    while u28 do
                        _TextButton9.Text = 'BUYING PHASE...'

                        for v30 = 1, u29 do
                            if not u28 then
                                break
                            end
                            if game.Players.LocalPlayer.Character then
                                if game.Players.LocalPlayer.Character:FindFirstChild('HumanoidRootPart') then
                                    local v31 = CFrame.new(1481.29224, 90.7404327, -871.491516)

                                    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v31

                                    wait(0.5)

                                    local _CurrentCamera = workspace.CurrentCamera

                                    _CurrentCamera.CFrame = CFrame.new(_CurrentCamera.CFrame.Position, v31.Position)

                                    wait(0.2)
                                    game:GetService('VirtualInputManager'):SendKeyEvent(true, 'E', false, game)
                                    wait(2)
                                    game:GetService('VirtualInputManager'):SendKeyEvent(false, 'E', false, game)
                                    wait(0.01)

                                    _TextButton9.Text = 'BOUGHT ' .. v30 .. '/' .. u29
                                end
                            end
                        end

                        if not u28 then
                            break
                        end

                        _TextButton9.Text = 'WAITING 90 SECONDS...'

                        wait(90)

                        if not u28 then
                            break
                        end

                        _TextButton9.Text = 'SELLING PHASE...'

                        for v33 = 1, u29 do
                            if not u28 then
                                break
                            end

                            local v34 = {
                                buffer.fromstring('!\nContraband\nSellable01'),
                            }

                            game:GetService('ReplicatedStorage'):WaitForChild('Shared'):WaitForChild('Util'):WaitForChild('Packet'):WaitForChild('RemoteEvent'):FireServer(unpack(v34))

                            _TextButton9.Text = 'SOLD ' .. v33 .. '/' .. u29

                            wait(0.5)
                        end

                        if not u28 then
                            break
                        end

                        _TextButton9.Text = 'WASHING MONEY...'

                        if game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChild('HumanoidRootPart') then
                            local v35 = CFrame.new(1487.9630126953125, 90.74089050292969, -838.0394287109375)
                            local v36 = v35.Position + Vector3.new(0, 2, 0)
                            local v37 = CFrame.new(v35.Position, v36)

                            game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v37

                            wait(0.5)

                            local _CurrentCamera2 = workspace.CurrentCamera

                            _CurrentCamera2.CFrame = CFrame.new(_CurrentCamera2.CFrame.Position, v36)

                            wait(0.2)
                            game:GetService('VirtualInputManager'):SendKeyEvent(true, 'E', false, game)
                            wait(2)
                            game:GetService('VirtualInputManager'):SendKeyEvent(false, 'E', false, game)
                            wait(0.5)
                        end
                        if u28 then
                            _TextButton9.Text = 'LOOP COMPLETED - RESTARTING...'

                            wait(2)
                        end
                    end
                end)
            end
        end
    end)
    _TextButton10.MouseButton1Click:Connect(function()
        u28 = false
        _TextButton9.Text = 'START AUTOFARM'
        _TextButton9.BackgroundColor3 = Color3.fromRGB(0, 100, 0)
        _TextButton10.Visible = false
    end)
end)
_TextButton3.MouseButton1Click:Connect(function()
    local _ScreenGui4 = Instance.new('ScreenGui')
    local _Frame4 = Instance.new('Frame')
    local _TextBox3 = Instance.new('TextBox')
    local _TextLabel4 = Instance.new('TextLabel')
    local _TextButton12 = Instance.new('TextButton')
    local _TextButton13 = Instance.new('TextButton')
    local _TextButton14 = Instance.new('TextButton')

    _ScreenGui4.Parent = game.Players.LocalPlayer:WaitForChild('PlayerGui')
    _ScreenGui4.Name = 'BloxaideBuyer'
    _Frame4.Parent = _ScreenGui4
    _Frame4.Size = UDim2.new(0, 300, 0, 200)
    _Frame4.Position = UDim2.new(0.5, -150, 0.5, -100)
    _Frame4.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    _Frame4.Active = true
    _Frame4.Draggable = true
    _TextLabel4.Parent = _Frame4
    _TextLabel4.Size = UDim2.new(1, 0, 0, 40)
    _TextLabel4.Position = UDim2.new(0, 0, 0, 0)
    _TextLabel4.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    _TextLabel4.Text = 'How many Bloxaides?'
    _TextLabel4.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextLabel4.TextScaled = true
    _TextBox3.Parent = _Frame4
    _TextBox3.Size = UDim2.new(0.8, 0, 0, 40)
    _TextBox3.Position = UDim2.new(0.1, 0, 0.2, 0)
    _TextBox3.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
    _TextBox3.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextBox3.Text = '1'
    _TextBox3.TextScaled = true
    _TextBox3.PlaceholderText = 'Enter amount'
    _TextButton12.Parent = _Frame4
    _TextButton12.Size = UDim2.new(0.8, 0, 0, 40)
    _TextButton12.Position = UDim2.new(0.1, 0, 0.45, 0)
    _TextButton12.BackgroundColor3 = Color3.fromRGB(0, 100, 0)
    _TextButton12.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextButton12.Text = 'START AUTOFARM'
    _TextButton12.TextScaled = true
    _TextButton13.Parent = _Frame4
    _TextButton13.Size = UDim2.new(0.8, 0, 0, 40)
    _TextButton13.Position = UDim2.new(0.1, 0, 0.75, 0)
    _TextButton13.BackgroundColor3 = Color3.fromRGB(150, 0, 0)
    _TextButton13.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextButton13.Text = 'STOP AUTOFARM'
    _TextButton13.TextScaled = true
    _TextButton13.Visible = false
    _TextButton14.Parent = _Frame4
    _TextButton14.Size = UDim2.new(0, 30, 0, 30)
    _TextButton14.Position = UDim2.new(1, -35, 0, 5)
    _TextButton14.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
    _TextButton14.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextButton14.Text = 'X'
    _TextButton14.TextScaled = true

    local u46 = false

    _TextButton14.MouseButton1Click:Connect(function()
        _ScreenGui4:Destroy()
    end)
    _TextButton12.MouseButton1Click:Connect(function()
        if not u46 then
            local u47 = tonumber(_TextBox3.Text) or 1

            if u47 > 0 then
                u46 = true
                _TextButton12.Text = 'AUTOFARM RUNNING...'
                _TextButton12.BackgroundColor3 = Color3.fromRGB(100, 100, 0)
                _TextButton13.Visible = true

                spawn(function()
                    while u46 do
                        _TextButton12.Text = 'BUYING PHASE...'

                        for v48 = 1, u47 do
                            if not u46 then
                                break
                            end
                            if game.Players.LocalPlayer.Character then
                                if game.Players.LocalPlayer.Character:FindFirstChild('HumanoidRootPart') then
                                    local v49 = CFrame.new(1473.9976806640625, 90.74050903320313, -865.5977783203125)

                                    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v49

                                    wait(0.5)

                                    local _CurrentCamera3 = workspace.CurrentCamera

                                    _CurrentCamera3.CFrame = CFrame.new(_CurrentCamera3.CFrame.Position, v49.Position)

                                    wait(0.2)
                                    game:GetService('VirtualInputManager'):SendKeyEvent(true, 'E', false, game)
                                    wait(2)
                                    game:GetService('VirtualInputManager'):SendKeyEvent(false, 'E', false, game)
                                    wait(0.01)

                                    _TextButton12.Text = 'BOUGHT ' .. v48 .. '/' .. u47
                                end
                            end
                        end

                        if not u46 then
                            break
                        end

                        _TextButton12.Text = 'WAITING 90 SECONDS...'

                        wait(90)

                        if not u46 then
                            break
                        end

                        _TextButton12.Text = 'SELLING PHASE...'

                        for v51 = 1, u47 do
                            if not u46 then
                                break
                            end

                            local v52 = {
                                buffer.fromstring('!\nContraband\nSellable12'),
                            }

                            game:GetService('ReplicatedStorage'):WaitForChild('Shared'):WaitForChild('Util'):WaitForChild('Packet'):WaitForChild('RemoteEvent'):FireServer(unpack(v52))

                            _TextButton12.Text = 'SOLD ' .. v51 .. '/' .. u47

                            wait(0.5)
                        end

                        if not u46 then
                            break
                        end

                        _TextButton12.Text = 'WASHING MONEY...'

                        if game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChild('HumanoidRootPart') then
                            local v53 = CFrame.new(1487.9630126953125, 90.74089050292969, -838.0394287109375)
                            local v54 = v53.Position + Vector3.new(0, 2, 0)
                            local v55 = CFrame.new(v53.Position, v54)

                            game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v55

                            wait(0.5)

                            local _CurrentCamera4 = workspace.CurrentCamera

                            _CurrentCamera4.CFrame = CFrame.new(_CurrentCamera4.CFrame.Position, v54)

                            wait(0.2)
                            game:GetService('VirtualInputManager'):SendKeyEvent(true, 'E', false, game)
                            wait(2)
                            game:GetService('VirtualInputManager'):SendKeyEvent(false, 'E', false, game)
                            wait(0.5)
                        end
                        if u46 then
                            _TextButton12.Text = 'LOOP COMPLETED - RESTARTING...'

                            wait(2)
                        end
                    end
                end)
            end
        end
    end)
    _TextButton13.MouseButton1Click:Connect(function()
        u46 = false
        _TextButton12.Text = 'START AUTOFARM'
        _TextButton12.BackgroundColor3 = Color3.fromRGB(0, 100, 0)
        _TextButton13.Visible = false
    end)
end)
_TextButton4.MouseButton1Click:Connect(function()
    local _ScreenGui5 = Instance.new('ScreenGui')
    local _Frame5 = Instance.new('Frame')
    local _TextBox4 = Instance.new('TextBox')
    local _TextLabel5 = Instance.new('TextLabel')
    local _TextButton15 = Instance.new('TextButton')
    local _TextButton16 = Instance.new('TextButton')
    local _TextButton17 = Instance.new('TextButton')

    _ScreenGui5.Parent = game.Players.LocalPlayer:WaitForChild('PlayerGui')
    _ScreenGui5.Name = 'WitchesBrewBuyer'
    _Frame5.Parent = _ScreenGui5
    _Frame5.Size = UDim2.new(0, 300, 0, 200)
    _Frame5.Position = UDim2.new(0.5, -150, 0.5, -100)
    _Frame5.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    _Frame5.Active = true
    _Frame5.Draggable = true
    _TextLabel5.Parent = _Frame5
    _TextLabel5.Size = UDim2.new(1, 0, 0, 40)
    _TextLabel5.Position = UDim2.new(0, 0, 0, 0)
    _TextLabel5.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    _TextLabel5.Text = 'How many Witches Brews?'
    _TextLabel5.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextLabel5.TextScaled = true
    _TextBox4.Parent = _Frame5
    _TextBox4.Size = UDim2.new(0.8, 0, 0, 40)
    _TextBox4.Position = UDim2.new(0.1, 0, 0.2, 0)
    _TextBox4.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
    _TextBox4.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextBox4.Text = '1'
    _TextBox4.TextScaled = true
    _TextBox4.PlaceholderText = 'Enter amount'
    _TextButton15.Parent = _Frame5
    _TextButton15.Size = UDim2.new(0.8, 0, 0, 40)
    _TextButton15.Position = UDim2.new(0.1, 0, 0.45, 0)
    _TextButton15.BackgroundColor3 = Color3.fromRGB(0, 100, 0)
    _TextButton15.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextButton15.Text = 'START AUTOFARM'
    _TextButton15.TextScaled = true
    _TextButton16.Parent = _Frame5
    _TextButton16.Size = UDim2.new(0.8, 0, 0, 40)
    _TextButton16.Position = UDim2.new(0.1, 0, 0.75, 0)
    _TextButton16.BackgroundColor3 = Color3.fromRGB(150, 0, 0)
    _TextButton16.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextButton16.Text = 'STOP AUTOFARM'
    _TextButton16.TextScaled = true
    _TextButton16.Visible = false
    _TextButton17.Parent = _Frame5
    _TextButton17.Size = UDim2.new(0, 30, 0, 30)
    _TextButton17.Position = UDim2.new(1, -35, 0, 5)
    _TextButton17.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
    _TextButton17.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextButton17.Text = 'X'
    _TextButton17.TextScaled = true

    local u64 = false

    _TextButton17.MouseButton1Click:Connect(function()
        _ScreenGui5:Destroy()
    end)
    _TextButton15.MouseButton1Click:Connect(function()
        if not u64 then
            local u65 = tonumber(_TextBox4.Text) or 1

            if u65 > 0 then
                u64 = true
                _TextButton15.Text = 'AUTOFARM RUNNING...'
                _TextButton15.BackgroundColor3 = Color3.fromRGB(100, 100, 0)
                _TextButton16.Visible = true

                spawn(function()
                    while u64 do
                        _TextButton15.Text = 'BUYING PHASE...'

                        for v66 = 1, u65 do
                            if not u64 then
                                break
                            end
                            if game.Players.LocalPlayer.Character then
                                if game.Players.LocalPlayer.Character:FindFirstChild('HumanoidRootPart') then
                                    local v67 = CFrame.new(1480.076416015625, 90.7408447265625, -827.0130004882813)

                                    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v67

                                    wait(0.5)

                                    local _CurrentCamera5 = workspace.CurrentCamera

                                    _CurrentCamera5.CFrame = CFrame.new(_CurrentCamera5.CFrame.Position, v67.Position)

                                    wait(0.2)
                                    game:GetService('VirtualInputManager'):SendKeyEvent(true, 'E', false, game)
                                    wait(2)
                                    game:GetService('VirtualInputManager'):SendKeyEvent(false, 'E', false, game)
                                    wait(0.01)

                                    _TextButton15.Text = 'BOUGHT ' .. v66 .. '/' .. u65
                                end
                            end
                        end

                        if not u64 then
                            break
                        end

                        _TextButton15.Text = 'WAITING 90 SECONDS...'

                        wait(90)

                        if not u64 then
                            break
                        end

                        _TextButton15.Text = 'SELLING PHASE...'

                        for v69 = 1, u65 do
                            if not u64 then
                                break
                            end

                            local v70 = {
                                buffer.fromstring('!\nContraband\nSellable13'),
                            }

                            game:GetService('ReplicatedStorage'):WaitForChild('Shared'):WaitForChild('Util'):WaitForChild('Packet'):WaitForChild('RemoteEvent'):FireServer(unpack(v70))

                            _TextButton15.Text = 'SOLD ' .. v69 .. '/' .. u65

                            wait(0.5)
                        end

                        if not u64 then
                            break
                        end

                        _TextButton15.Text = 'WASHING MONEY...'

                        if game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChild('HumanoidRootPart') then
                            local v71 = CFrame.new(1487.9630126953125, 90.74089050292969, -838.0394287109375)
                            local v72 = v71.Position + Vector3.new(0, 2, 0)
                            local v73 = CFrame.new(v71.Position, v72)

                            game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v73

                            wait(0.5)

                            local _CurrentCamera6 = workspace.CurrentCamera

                            _CurrentCamera6.CFrame = CFrame.new(_CurrentCamera6.CFrame.Position, v72)

                            wait(0.2)
                            game:GetService('VirtualInputManager'):SendKeyEvent(true, 'E', false, game)
                            wait(2)
                            game:GetService('VirtualInputManager'):SendKeyEvent(false, 'E', false, game)
                            wait(0.5)
                        end
                        if u64 then
                            _TextButton15.Text = 'LOOP COMPLETED - RESTARTING...'

                            wait(2)
                        end
                    end
                end)
            end
        end
    end)
    _TextButton16.MouseButton1Click:Connect(function()
        u64 = false
        _TextButton15.Text = 'START AUTOFARM'
        _TextButton15.BackgroundColor3 = Color3.fromRGB(0, 100, 0)
        _TextButton16.Visible = false
    end)
end)
_TextButton5.MouseButton1Click:Connect(function()
    local _ScreenGui6 = Instance.new('ScreenGui')
    local _Frame6 = Instance.new('Frame')
    local _TextBox5 = Instance.new('TextBox')
    local _TextLabel6 = Instance.new('TextLabel')
    local _TextButton18 = Instance.new('TextButton')
    local _TextButton19 = Instance.new('TextButton')
    local _TextButton20 = Instance.new('TextButton')

    _ScreenGui6.Parent = game.Players.LocalPlayer:WaitForChild('PlayerGui')
    _ScreenGui6.Name = 'FireworksBuyer'
    _Frame6.Parent = _ScreenGui6
    _Frame6.Size = UDim2.new(0, 300, 0, 200)
    _Frame6.Position = UDim2.new(0.5, -150, 0.5, -100)
    _Frame6.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    _Frame6.Active = true
    _Frame6.Draggable = true
    _TextLabel6.Parent = _Frame6
    _TextLabel6.Size = UDim2.new(1, 0, 0, 40)
    _TextLabel6.Position = UDim2.new(0, 0, 0, 0)
    _TextLabel6.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    _TextLabel6.Text = 'How many Fireworks Boxes?'
    _TextLabel6.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextLabel6.TextScaled = true
    _TextBox5.Parent = _Frame6
    _TextBox5.Size = UDim2.new(0.8, 0, 0, 40)
    _TextBox5.Position = UDim2.new(0.1, 0, 0.2, 0)
    _TextBox5.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
    _TextBox5.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextBox5.Text = '1'
    _TextBox5.TextScaled = true
    _TextBox5.PlaceholderText = 'Enter amount'
    _TextButton18.Parent = _Frame6
    _TextButton18.Size = UDim2.new(0.8, 0, 0, 40)
    _TextButton18.Position = UDim2.new(0.1, 0, 0.45, 0)
    _TextButton18.BackgroundColor3 = Color3.fromRGB(0, 100, 0)
    _TextButton18.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextButton18.Text = 'START AUTOFARM'
    _TextButton18.TextScaled = true
    _TextButton19.Parent = _Frame6
    _TextButton19.Size = UDim2.new(0.8, 0, 0, 40)
    _TextButton19.Position = UDim2.new(0.1, 0, 0.75, 0)
    _TextButton19.BackgroundColor3 = Color3.fromRGB(150, 0, 0)
    _TextButton19.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextButton19.Text = 'STOP AUTOFARM'
    _TextButton19.TextScaled = true
    _TextButton19.Visible = false
    _TextButton20.Parent = _Frame6
    _TextButton20.Size = UDim2.new(0, 30, 0, 30)
    _TextButton20.Position = UDim2.new(1, -35, 0, 5)
    _TextButton20.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
    _TextButton20.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextButton20.Text = 'X'
    _TextButton20.TextScaled = true

    local u82 = false

    _TextButton20.MouseButton1Click:Connect(function()
        _ScreenGui6:Destroy()
    end)
    _TextButton18.MouseButton1Click:Connect(function()
        if not u82 then
            local u83 = tonumber(_TextBox5.Text) or 1

            if u83 > 0 then
                u82 = true
                _TextButton18.Text = 'AUTOFARM RUNNING...'
                _TextButton18.BackgroundColor3 = Color3.fromRGB(100, 100, 0)
                _TextButton19.Visible = true

                spawn(function()
                    while u82 do
                        _TextButton18.Text = 'BUYING PHASE...'

                        for v84 = 1, u83 do
                            if not u82 then
                                break
                            end
                            if game.Players.LocalPlayer.Character then
                                if game.Players.LocalPlayer.Character:FindFirstChild('HumanoidRootPart') then
                                    local v85 = CFrame.new(1486.23486328125, 90.74092102050781, -829.7073974609375)

                                    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v85

                                    wait(0.5)

                                    local _CurrentCamera7 = workspace.CurrentCamera

                                    _CurrentCamera7.CFrame = CFrame.new(_CurrentCamera7.CFrame.Position, v85.Position)

                                    wait(0.2)
                                    game:GetService('VirtualInputManager'):SendKeyEvent(true, 'E', false, game)
                                    wait(2)
                                    game:GetService('VirtualInputManager'):SendKeyEvent(false, 'E', false, game)
                                    wait(0.01)

                                    _TextButton18.Text = 'BOUGHT ' .. v84 .. '/' .. u83
                                end
                            end
                        end

                        if not u82 then
                            break
                        end

                        _TextButton18.Text = 'WAITING 90 SECONDS...'

                        wait(90)

                        if not u82 then
                            break
                        end

                        _TextButton18.Text = 'SELLING PHASE...'

                        for v87 = 1, u83 do
                            if not u82 then
                                break
                            end

                            local v88 = {
                                buffer.fromstring('!\nContraband\nSellable10'),
                            }

                            game:GetService('ReplicatedStorage'):WaitForChild('Shared'):WaitForChild('Util'):WaitForChild('Packet'):WaitForChild('RemoteEvent'):FireServer(unpack(v88))

                            _TextButton18.Text = 'SOLD ' .. v87 .. '/' .. u83

                            wait(0.5)
                        end

                        if not u82 then
                            break
                        end

                        _TextButton18.Text = 'WASHING MONEY...'

                        if game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChild('HumanoidRootPart') then
                            local v89 = CFrame.new(1487.9630126953125, 90.74089050292969, -838.0394287109375)
                            local v90 = v89.Position + Vector3.new(0, 2, 0)
                            local v91 = CFrame.new(v89.Position, v90)

                            game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v91

                            wait(0.5)

                            local _CurrentCamera8 = workspace.CurrentCamera

                            _CurrentCamera8.CFrame = CFrame.new(_CurrentCamera8.CFrame.Position, v90)

                            wait(0.2)
                            game:GetService('VirtualInputManager'):SendKeyEvent(true, 'E', false, game)
                            wait(2)
                            game:GetService('VirtualInputManager'):SendKeyEvent(false, 'E', false, game)
                            wait(0.5)
                        end
                        if u82 then
                            _TextButton18.Text = 'LOOP COMPLETED - RESTARTING...'

                            wait(2)
                        end
                    end
                end)
            end
        end
    end)
    _TextButton19.MouseButton1Click:Connect(function()
        u82 = false
        _TextButton18.Text = 'START AUTOFARM'
        _TextButton18.BackgroundColor3 = Color3.fromRGB(0, 100, 0)
        _TextButton19.Visible = false
    end)
end)
