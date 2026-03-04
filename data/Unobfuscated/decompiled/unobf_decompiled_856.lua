
local v1 = loadstring(game:HttpGet('https://raw.githubusercontent.com/AstroXTeam/Project-/refs/heads/main/V3.lua1.txt'))():MakeWindow({
    Title = 'SpiderXHub\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fe0f}| FE Script SCP-096',
    SaveFolder = 'AstroX Rip',
})
local _AddMinimizeButton = v1.AddMinimizeButton
local v3 = {
    Button = {
        Image = 'rbxassetid://128416057250283',
    },
    Corner = {
        CornerRadius = UDim.new(0, 10),
    },
}

_AddMinimizeButton(v1, v3)

local v4 = v1:MakeTab({
    'Tab',
    'rbxassetid://',
})

v4:AddSection({
    'Information',
})
v4:AddDiscordInvite({
    Name = 'SpiderScriptRB | Community',
    Logo = 'rbxassetid://112914630697532',
    Invite = 't.me/SpiderScriptRB',
})
v4:AddParagraph({
    '\u{fffd}\u{43e}\u{43f}.\u{418}\u{43d}\u{444}\u{43e}\u{440}\u{43c}\u{430}\u{446}\u{438}\u{44f}',
    '\u{fffd}\u{43a}\u{440}\u{438}\u{43f}\u{442} \u{431}\u{44b}\u{43b} \u{441}\u{434}\u{435}\u{43b}\u{430}\u{43d} \u{434}\u{43b}\u{44f} \u{442}\u{440}\u{43e}\u{43b}\u{43b}\u{438}\u{43d}\u{433}\u{430} \u{438} \u{434}\u{43b}\u{44f} \u{443}\u{434}\u{43e}\u{431}\u{441}\u{442}\u{432}\u{430} \u{44e}\u{437}\u{435}\u{440}\u{43e}\u{432}',
})

local v5 = v1:MakeTab({
    'Fling Player',
    'rbxassetid://',
})

v5:AddParagraph({
    '\u{fffd}\u{43e}\u{43f}.\u{418}\u{43d}\u{444}\u{43e}\u{440}\u{43c}\u{430}\u{446}\u{438}\u{44f} \u{43e} Fling',
    'Fling - \u{41e}\u{442}\u{43a}\u{438}\u{434}\u{44b}\u{432}\u{430}\u{435}\u{442} \u{438}\u{433}\u{440}\u{43e}\u{43a}\u{43e}\u{432} \u{43e}\u{447}\u{435}\u{43d}\u{44c} \u{434}\u{430}\u{43b}\u{435}\u{43a}\u{43e},\u{435}\u{441}\u{442}\u{44c} \u{438} \u{441}\u{432}\u{43e}\u{438} \u{43c}\u{438}\u{43d}\u{443}\u{441}\u{44b} \u{44d}\u{442}\u{43e} \u{43d}\u{435} \u{440}\u{430}\u{431}\u{43e}\u{442}\u{430}\u{435}\u{442} \u{432}\u{43e} \u{432}\u{441}\u{435}\u{445} \u{440}\u{435}\u{436}\u{438}\u{43c}\u{430}\u{445}',
})
v5:AddSection({
    '\u{fffd}\u{44b}\u{43a}\u{438}\u{434}\u{44b}\u{432}\u{430}\u{442}\u{44c} \u{418}\u{433}\u{440}\u{43e}\u{43a}\u{43e}\u{432} \u{43d}\u{430}\u{445}\u{443}\u{439}',
})
v5:AddButton({
    Name = 'FlingV1',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Luarmor123/community-Y-HUB/refs/heads/main/Fling-GUI'))()
        Print('\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}')
    end,
})
v5:AddButton({
    Name = 'FlingV2',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/rfKaavP3'))()
        Print('\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}')
    end,
})

local v6 = v1:MakeTab({
    'FE SCP-096',
    'rbxassetid://',
})

v6:AddSection({
    '\u{fffd}\u{442}\u{430}\u{442}\u{44c} \u{434}\u{43e}\u{43b}\u{431}\u{430}\u{435}\u{431}\u{43e}\u{43c}',
})
v6:AddParagraph({
    '\u{fffd}\u{43e}\u{43f}.\u{418}\u{43d}\u{444}\u{43e}\u{440}\u{43c}\u{430}\u{446}\u{438}\u{44f} o Animation SCP 096',
    '\u{fffd}\u{43a}\u{440}\u{438}\u{43f}\u{442} \u{43d}\u{430} \u{430}\u{43d}\u{438}\u{43c}\u{430}\u{446}\u{438}\u{44e} \u{421}\u{43a}\u{440}\u{43e}\u{43c}\u{43d}\u{438}\u{43a}\u{430} \u{43e}\u{447}\u{435}\u{43d}\u{44c} \u{445}\u{43e}\u{440}\u{43e}\u{448}\u{43e} \u{43f}\u{43e}\u{434}\u{43e}\u{439}\u{434}\u{451}\u{442} \u{434}\u{43b}\u{44f} \u{442}\u{440}\u{43e}\u{43b}\u{43b}\u{438}\u{43d}\u{433}\u{430}',
})
v6:AddButton({
    Name = 'SCP 096',
    Callback = function()
        loadstring(game:HttpGet('https://pastefy.app/M25RnnGm/raw'))('https://t.me/SpiderScriptRB', true, 'BY:G10')
        Print('\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}')
    end,
})

local v7 = v1:MakeTab({
    'Normal Function',
    'rbxassetid://',
})

v7:AddSection({
    '\u{fffd}\u{43e}\u{442}\u{44b} \u{435}\u{431}\u{430}\u{43d}\u{43d}\u{44b}\u{435}',
})
v7:AddButton({
    Name = 'Anti fling',
    Callback = function()
        local _RunService = game:GetService('RunService')
        local _Players = game:GetService('Players')
        local _LocalPlayer = _Players.LocalPlayer
        local v20 = _RunService.Stepped:Connect(function()
            local v11 = _Players
            local v12, v13, v14 = pairs(v11:GetPlayers())

            while true do
                local u15

                v14, u15 = v12(v13, v14)

                if v14 == nil then
                    break
                end

                task.spawn(function()
                    if u15 ~= _LocalPlayer and u15.Character then
                        local v16, v17, v18 = pairs(u15.Character:GetChildren())

                        while true do
                            local u19

                            v18, u19 = v16(v17, v18)

                            if v18 == nil then
                                break
                            end

                            pcall(function()
                                if u19:IsA('BasePart') then
                                    u19.CanCollide = false
                                    u19.Velocity = Vector3.new(0, 0, 0)
                                    u19.RotVelocity = Vector3.new(0, 0, 0)
                                    u19.CustomPhysicalProperties = PhysicalProperties.new(0, 0, 0, 0, 0)
                                    u19.Massless = true
                                elseif u19:IsA('Accessory') then
                                    u19.Handle.CanCollide = false
                                    u19.Handle.Velocity = Vector3.new(0, 0, 0)
                                    u19.RotVelocity = Vector3.new(0, 0, 0)
                                    u19.CustomPhysicalProperties = PhysicalProperties.new(0, 0, 0, 0, 0)
                                    u19.Massless = true
                                end
                            end)
                        end
                    end
                end)
            end
        end)

        repeat
            task.wait()
        until _G.AntiFlingToggled == false

        v20:Disconnect()
        Print('\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}')
    end,
})
v7:AddButton({
    Name = 'Shift Lock',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/eZSh2yiw'))()
        Print('\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}')
    end,
})
v7:AddButton({
    Name = 'TP Player',
    Callback = function()
        local _Players2 = game:GetService('Players')
        local _LocalPlayer2 = _Players2.LocalPlayer
        local _ScreenGui = Instance.new('ScreenGui')
        local v24 = _LocalPlayer2

        _ScreenGui.Parent = _LocalPlayer2.WaitForChild(v24, 'PlayerGui')
        _ScreenGui.Name = 'TPGui'
        _ScreenGui.ResetOnSpawn = false

        local _Frame = Instance.new('Frame')

        _Frame.Parent = _ScreenGui
        _Frame.Size = UDim2.new(0, 200, 0, 300)
        _Frame.Position = UDim2.new(0, 10, 0, 10)
        _Frame.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
        _Frame.BorderSizePixel = 0
        _Frame.Active = true
        _Frame.Draggable = true
        _Frame.Visible = true

        local _TextLabel = Instance.new('TextLabel')

        _TextLabel.Parent = _Frame
        _TextLabel.Size = UDim2.new(1, 0, 0, 50)
        _TextLabel.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
        _TextLabel.Text = 'TP to Player'
        _TextLabel.TextColor3 = Color3.new(1, 1, 1)
        _TextLabel.Font = Enum.Font.SourceSans
        _TextLabel.TextSize = 20

        local _ScrollingFrame = Instance.new('ScrollingFrame')

        _ScrollingFrame.Parent = _Frame
        _ScrollingFrame.Size = UDim2.new(1, 0, 1, -50)
        _ScrollingFrame.Position = UDim2.new(0, 0, 0, 50)
        _ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
        _ScrollingFrame.ScrollBarThickness = 8
        _ScrollingFrame.BackgroundColor3 = Color3.fromRGB(40, 40, 40)

        local function v38()
            _ScrollingFrame:ClearAllChildren()

            local v28 = _Players2
            local v29, v30, v31 = ipairs(v28:GetPlayers())
            local v32 = 0

            while true do
                local u33

                v31, u33 = v29(v30, v31)

                if v31 == nil then
                    break
                end
                if u33 ~= _LocalPlayer2 then
                    local _TextButton = Instance.new('TextButton')

                    _TextButton.Parent = _ScrollingFrame
                    _TextButton.Size = UDim2.new(1, -10, 0, 30)
                    _TextButton.Position = UDim2.new(0, 5, 0, v32)
                    _TextButton.Text = u33.Name
                    _TextButton.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
                    _TextButton.TextColor3 = Color3.new(1, 1, 1)
                    _TextButton.Font = Enum.Font.SourceSans
                    _TextButton.TextSize = 18
                    v32 = v32 + 35

                    _TextButton.MouseButton1Click:Connect(function()
                        local _Character = u33.Character

                        if _Character and _Character:FindFirstChild('HumanoidRootPart') then
                            local _HumanoidRootPart = _Character.HumanoidRootPart
                            local _LookVector = _HumanoidRootPart.CFrame.LookVector

                            _LocalPlayer2.Character.HumanoidRootPart.CFrame = _HumanoidRootPart.CFrame - _LookVector * 2 + Vector3.new(0, 0.5, 0)
                        end
                    end)
                end
            end

            _ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, v32)
        end

        _Players2.PlayerAdded:Connect(v38)
        _Players2.PlayerRemoving:Connect(v38)
        v38()

        local _TextButton2 = Instance.new('TextButton')

        _TextButton2.Parent = _ScreenGui
        _TextButton2.Size = UDim2.new(0, 50, 0, 50)
        _TextButton2.Position = UDim2.new(0, 44, 0, 435)
        _TextButton2.BackgroundColor3 = Color3.fromRGB(100, 100, 255)
        _TextButton2.Text = 'TP'
        _TextButton2.TextColor3 = Color3.new(1, 1, 1)
        _TextButton2.Font = Enum.Font.SourceSansBold
        _TextButton2.TextSize = 18
        _TextButton2.BorderSizePixel = 0
        _TextButton2.Active = true
        _TextButton2.ClipsDescendants = true
        _TextButton2.AnchorPoint = Vector2.new(0, 0)

        local _UICorner = Instance.new('UICorner')

        _UICorner.CornerRadius = UDim.new(1, 0)
        _UICorner.Parent = _TextButton2

        _TextButton2.MouseButton1Click:Connect(function()
            _Frame.Visible = not _Frame.Visible
        end)
        Print('\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}')
    end,
})
