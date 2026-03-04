
local v1 = loadstring(game:HttpGet('https://raw.githubusercontent.com/DenDenZZZ/Orion-UI-Library/refs/heads/main/source'))()
local v2 = v1:MakeWindow({
    Name = 'Death ball | Depth hub | Trial',
    HidePremium = false,
    SaveConfig = false,
    ConfigFolder = nil,
    IntroEnabled = true,
    IntroText = 'Made By Depth',
    Icon = 'rbxassetid://8834748103',
    IntroIcon = 'rbxassetid://8834748103',
})

v1:MakeNotification({
    Name = 'This Script does not support some executor on pc.',
    Content = 'Better way Use mobile executor.',
    Image = 'rbxassetid://4483345998',
    Time = 7,
})
v1:MakeNotification({
    Name = 'Auto Parry made by kalas.',
    Content = 'Execute!.',
    Image = 'rbxassetid://4483345998',
    Time = 5,
})

local v3 = v2:MakeTab({
    Name = 'Automatic',
    Icon = 'rbxassetid://8834748103',
    PremiumOnly = false,
})

v3:AddSection({
    Name = 'Automatic',
})
v3:AddParagraph('Updated', 'Fixed Auto Parry')
v3:AddParagraph('Function: Auto Parry', 'Automatic Parry when ball is close to you at 15 studs or 20 (Only Detect Ball if Ball has Red colour')
v3:AddToggle({
    Name = 'Auto Parry',
    Default = false,
    Callback = function(p4)
        if p4 then
            loadstring(game:HttpGet('https://raw.githubusercontent.com/sirapobsriumang/Hehehaha/refs/heads/main/Dadball'))()
        end
    end,
})
v3:AddToggle({
    Name = 'Auto Perfect Parry',
    Default = false,
    Callback = function(_) end,
})
v3:AddSlider({
    Name = 'Parry Range',
    Min = 15,
    Max = 20,
    Default = 5,
    Color = Color3.fromRGB(8, 143, 143),
    Increment = 1,
    ValueName = 'Studs',
    Callback = function(p5)
        print(p5)
    end,
})
v3:AddToggle({
    Name = 'Auto Parry Range Show',
    Default = false,
    Callback = function(p6)
        if p6 then
            local u7 = {}

            local function _()
                return game.Players.LocalPlayer
            end

            local u8 = 10

            local function v14()
                local _ParryRange = workspace:FindFirstChild('Parry Range')

                if _ParryRange then
                    _ParryRange:Destroy()
                end

                local _Part = Instance.new('Part', workspace)

                _Part.Name = 'Parry Range'
                _Part.Material = Enum.Material.ForceField
                _Part.CastShadow = false
                _Part.CanCollide = false
                _Part.Anchored = true
                _Part.BrickColor = BrickColor.new(1004)
                _Part.Shape = Enum.PartType.Ball

                local _LocalPlayer = game:GetService('Players').LocalPlayer

                u7.ViewParryArea = true

                while u7.ViewParryArea do
                    task.wait()

                    local v12 = _LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()
                    local v13 = v12:FindFirstChild('HumanoidRootPart') or v12.PrimaryPart

                    if v13 then
                        _Part.CFrame = CFrame.new(v13.Position)
                        _Part.Size = Vector3.new(u8, u8, u8)

                        if v12:FindFirstChild('Highlight') then
                            _Part.BrickColor = BrickColor.new(1004)
                            u8 = 25
                        else
                            _Part.BrickColor = BrickColor.new(1023)
                            u8 = 25
                        end

                        _Part.Position = v13.Position
                    else
                        _Part.Position = Vector3.new(1000, 1000, 1000)
                    end
                end
            end

            while true do
                v14()
                task.wait()
            end
        else
            return
        end
    end,
})
v3:AddButton({
    Name = 'Manual Spam',
    Callback = function()
        local _LocalPlayer2 = game.Players.LocalPlayer
        local _ScreenGui = Instance.new('ScreenGui')

        _ScreenGui.Parent = _LocalPlayer2:WaitForChild('PlayerGui')

        local _TextButton = Instance.new('TextButton')

        _TextButton.Parent = _ScreenGui
        _TextButton.Size = UDim2.new(0, 100, 0, 50)
        _TextButton.Position = UDim2.new(0, 10, 0, 10)
        _TextButton.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
        _TextButton.Text = 'Start Spam'
        _TextButton.TextSize = 14
        _TextButton.TextColor3 = Color3.new(1, 1, 1)
        _TextButton.AutoButtonColor = true

        local u18 = false
        local _VirtualInputManager = game:GetService('VirtualInputManager')

        local function u20()
            while u18 do
                _VirtualInputManager:SendKeyEvent(true, 'F', false, game)
                wait()
            end
        end

        _TextButton.MouseButton1Click:Connect(function()
            u18 = not u18

            if u18 then
                _TextButton.Text = 'Stop Spam'
                _TextButton.BackgroundColor3 = Color3.fromRGB(0, 255, 0)

                u20()
            else
                _TextButton.Text = 'Start Spam'
                _TextButton.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
            end
        end)

        local u21 = nil
        local u22 = nil
        local u23 = nil
        local u24 = nil

        local function u27(p25)
            local v26 = p25.Position - u23

            _TextButton.Position = UDim2.new(u24.X.Scale, u24.X.Offset + v26.X, u24.Y.Scale, u24.Y.Offset + v26.Y)
        end

        _TextButton.InputBegan:Connect(function(p28)
            if p28.UserInputType == Enum.UserInputType.MouseButton1 or p28.UserInputType == Enum.UserInputType.Touch then
                u21 = true
                u23 = p28.Position
                u24 = _TextButton.Position

                p28.Changed:Connect(function()
                    if p28.UserInputState == Enum.UserInputState.End then
                        u21 = false
                    end
                end)
            end
        end)
        _TextButton.InputChanged:Connect(function(p29)
            if p29.UserInputType == Enum.UserInputType.MouseMovement or p29.UserInputType == Enum.UserInputType.Touch then
                u22 = p29
            end
        end)
        _TextButton.Parent.InputChanged:Connect(function(p30)
            if p30 == u22 and u21 then
                u27(p30)
            end
        end)
    end,
})

local v31 = v2:MakeTab({
    Name = 'Boss',
    Icon = 'rbxassetid://4483345998',
    PremiumOnly = false,
})

v31:AddSection({
    Name = 'Auto Farm',
})
v31:AddButton({
    Name = 'Auto Win Mech Boss',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(459, 514, 988)
    end,
})
v31:AddButton({
    Name = 'Auto Win Spirit Boss',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(291, 284, 1065)
    end,
})
v1:Init()
