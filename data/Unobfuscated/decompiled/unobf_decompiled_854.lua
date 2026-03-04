
local _LocalPlayer = game.Players.LocalPlayer
local _ScreenGui = Instance.new('ScreenGui')
local _TextButton = Instance.new('TextButton')
local _UICorner = Instance.new('UICorner')

_ScreenGui.Parent = game.CoreGui
_ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
_TextButton.Parent = _ScreenGui
_TextButton.BackgroundColor3 = Color3.fromRGB(160, 160, 160)
_TextButton.BorderSizePixel = 0
_TextButton.Position = UDim2.new(0.6826, 0, 0.1626, 0)
_TextButton.Size = UDim2.new(0.0666, 0, 0.1169, 0)
_TextButton.Font = Enum.Font.SourceSans
_TextButton.Text = 'OFF'
_TextButton.TextColor3 = Color3.fromRGB(245, 245, 245)
_TextButton.TextScaled = true
_TextButton.TextWrapped = true
_TextButton.Draggable = true
_UICorner.Parent = _TextButton

local u5 = workspace:WaitForChild('Live'):WaitForChild(_LocalPlayer.Name)
local u6 = false
local u7 = {}
local u8 = 'rbxassetid://10471336737'
local _Players = game:GetService('Players')
local _RunService = game:GetService('RunService')
local _LocalPlayer2 = _Players.LocalPlayer

local function u22()
    local _Character = _LocalPlayer2.Character

    if not (_Character and _Character:FindFirstChild('HumanoidRootPart')) then
        return nil
    end

    local _HumanoidRootPart = _Character.HumanoidRootPart
    local _huge = math.huge
    local v15 = _Players
    local v16, v17, v18 = ipairs(v15:GetPlayers())
    local v19 = nil

    while true do
        local v20

        v18, v20 = v16(v17, v18)

        if v18 == nil then
            break
        end
        if v20 ~= _LocalPlayer2 and v20.Character and v20.Character:FindFirstChild('HumanoidRootPart') then
            local _Magnitude = (_HumanoidRootPart.Position - v20.Character.HumanoidRootPart.Position).Magnitude

            if _Magnitude < _huge then
                v19 = v20
                _huge = _Magnitude
            end
        end
    end

    return v19
end
local function u32()
    local v23 = _LocalPlayer2.Character or _LocalPlayer2.CharacterAdded:Wait()
    local _Humanoid = v23:WaitForChild('Humanoid')
    local _HumanoidRootPart2 = v23:WaitForChild('HumanoidRootPart')

    _Humanoid.AutoRotate = false

    local v26 = _Humanoid
    local u27 = _Humanoid.GetPropertyChangedSignal(v26, 'AutoRotate'):Connect(function()
        if _Humanoid.AutoRotate == true then
            _Humanoid.AutoRotate = false
        end
    end)
    local u28 = u22()

    if u28 then
        local u29 = tick()
        local u30 = nil

        u30 = _RunService.RenderStepped:Connect(function()
            if tick() - u29 <= 3 then
                if u28.Character and u28.Character:FindFirstChild('HumanoidRootPart') then
                    local _Position = u28.Character.HumanoidRootPart.Position

                    _HumanoidRootPart2.CFrame = CFrame.lookAt(_HumanoidRootPart2.Position, Vector3.new(_Position.X, _HumanoidRootPart2.Position.Y, _Position.Z))
                end
            else
                u30:Disconnect()
                u27:Disconnect()

                _Humanoid.AutoRotate = true
            end
        end)
    end
end
local function u38(_)
    local _VirtualInputManager = game:GetService('VirtualInputManager')
    local v34 = _VirtualInputManager

    _VirtualInputManager.SendKeyEvent(v34, true, Enum.KeyCode.Space, false, game)
    task.delay(1, function()
        _VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.Space, false, game)
    end)
    task.wait(0.29)

    local v35 = {
        {
            Mobile = true,
            Goal = 'LeftClick',
        },
    }

    game:GetService('Players').LocalPlayer.Character.Communicate:FireServer(unpack(v35))
    task.wait(0.1)
    task.wait(0.5)

    local v36 = {
        {
            Goal = 'LeftClickRelease',
            Mobile = true,
        },
    }

    game:GetService('Players').LocalPlayer.Character.Communicate:FireServer(unpack(v36))
    u32()

    local v37 = {
        {
            Dash = Enum.KeyCode.W,
            Key = Enum.KeyCode.Q,
            Goal = 'KeyPress',
        },
    }

    game:GetService('Players').LocalPlayer.Character.Communicate:FireServer(unpack(v37))
end
local function u50()
    local v49 = u5:GetAttributeChangedSignal('Combo'):Connect(function()
        if u5:GetAttribute('Combo') == 4 then
            local u39 = _LocalPlayer2.Character or _LocalPlayer2.CharacterAdded:Wait()
            local v40 = u39
            local v41 = u39.WaitForChild(v40, 'Humanoid')
            local v43 = v41.AnimationPlayed:Connect(function(p42)
                if p42.Animation and p42.Animation.AnimationId == u8 then
                    u38(u39)
                end
            end)

            table.insert(u7, v43)

            local v44, v45, v46 = ipairs(v41:GetPlayingAnimationTracks())
            local v47 = u39

            while true do
                local v48

                v46, v48 = v44(v45, v46)

                if v46 == nil then
                    break
                end
                if v48.Animation and v48.Animation.AnimationId == u8 then
                    u38(v47)

                    break
                end
            end
        end
    end)

    table.insert(u7, v49)
end
local function u55()
    local v51, v52, v53 = ipairs(u7)

    while true do
        local v54

        v53, v54 = v51(v52, v53)

        if v53 == nil then
            break
        end

        v54:Disconnect()
    end

    u7 = {}
end

_TextButton.MouseButton1Click:Connect(function()
    u6 = not u6
    _TextButton.Text = u6 and 'ON' or 'OFF'

    if u6 then
        u50()
    else
        u55()
    end
end)
_LocalPlayer2.CharacterAdded:Connect(function()
    u6 = false
    _TextButton.Text = 'OFF'

    u55()
end)
