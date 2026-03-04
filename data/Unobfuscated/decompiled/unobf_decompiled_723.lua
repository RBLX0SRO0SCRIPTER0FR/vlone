
local v1 = '7.53'
local v2 = 'feFLIP'
local _E = Enum.KeyCode.E
local _R = Enum.KeyCode.R
local _T = Enum.KeyCode.T

game:GetService('ContextActionService')

local _Players = game:GetService('Players')
local _LocalPlayer = _Players.LocalPlayer
local u8 = 0.0174533

function zeezyFrontflip()
    _LocalPlayer.Character.Humanoid:ChangeState('Jumping')
    wait()

    _LocalPlayer.Character.Humanoid.Sit = true

    for v9 = 1, 360 do
        delay(v9 / 720, function()
            _LocalPlayer.Character.Humanoid.Sit = true
            _LocalPlayer.Character.HumanoidRootPart.CFrame = _LocalPlayer.Character.HumanoidRootPart.CFrame * CFrame.Angles(-u8, 0, 0)
        end)
    end

    wait(0.55)

    _LocalPlayer.Character.Humanoid.Sit = false
end
function zeezyBackflip()
    _LocalPlayer.Character.Humanoid:ChangeState('Jumping')
    wait()

    _LocalPlayer.Character.Humanoid.Sit = true

    for v10 = 1, 360 do
        delay(v10 / 720, function()
            _LocalPlayer.Character.Humanoid.Sit = true
            _LocalPlayer.Character.HumanoidRootPart.CFrame = _LocalPlayer.Character.HumanoidRootPart.CFrame * CFrame.Angles(u8, 0, 0)
        end)
    end

    wait(0.55)

    _LocalPlayer.Character.Humanoid.Sit = false
end
function zeezyAirjump()
    _LocalPlayer.Character:FindFirstChildOfClass('Humanoid'):ChangeState('Seated')
    wait()
    _LocalPlayer.Character:FindFirstChildOfClass('Humanoid'):ChangeState('Jumping')
end

local _UserInputService = game:GetService('UserInputService')

if _UserInputService.KeyboardEnabled then
    _UserInputService.InputBegan:Connect(function(p12, p13)
        if not p13 then
            if p12.KeyCode ~= _E then
                if p12.KeyCode ~= _R then
                    if p12.KeyCode == _T then
                        zeezyAirjump()
                    end
                else
                    zeezyBackflip()
                end
            else
                zeezyFrontflip()
            end
        end
    end)
    print(v2 .. ' ' .. v1 .. ' loaded successfully with keyboard support')
    print('made by astraoutlight on discord')

    local _Sound = Instance.new('Sound', workspace)

    _Sound.PlaybackSpeed = 1.5
    _Sound.Volume = 0.15
    _Sound.SoundId = 'rbxassetid://170765130'
    _Sound.PlayOnRemove = true

    _Sound:Destroy()
    game.StarterGui:SetCore('SendNotification', {
        Title = 'feFlip',
        Text = 'Loaded, keybinds are E, R, T.',
        Icon = 'rbxassetid://505845268',
        Duration = 10,
        Button1 = 'Ok',
    })
else
    local _ScreenGui = Instance.new('ScreenGui')

    _ScreenGui.Name = 'feFlipUI'
    _ScreenGui.ResetOnSpawn = false
    _ScreenGui.Parent = _Players.LocalPlayer:WaitForChild('PlayerGui')

    local u16 = {}
    local u17 = nil

    local function u29()
        if u17 then
            local _huge = math.huge
            local v19 = -math.huge
            local _huge2 = math.huge
            local v21 = -math.huge
            local v22, v23, v24 = ipairs(u16)

            while true do
                local v25

                v24, v25 = v22(v23, v24)

                if v24 == nil then
                    break
                end

                local _AbsolutePosition = v25.AbsolutePosition
                local _AbsoluteSize = v25.AbsoluteSize

                _huge = math.min(_huge, _AbsolutePosition.X)
                v19 = math.max(v19, _AbsolutePosition.X + _AbsoluteSize.X)
                _huge2 = math.min(_huge2, _AbsolutePosition.Y)
                v21 = math.max(v21, _AbsolutePosition.Y + _AbsoluteSize.Y)
            end

            local v28 = 10

            u17.Size = UDim2.new(0, v19 - _huge + v28 * 2, 0, v21 - _huge2 + v28 * 2)
            u17.Position = UDim2.new(0, _huge - v28, 0, _huge2 - v28)
        end
    end
    local function v48(p30, p31, p32, p33)
        local _TextButton = Instance.new('TextButton')

        _TextButton.Name = p30
        _TextButton.Text = p31
        _TextButton.Size = UDim2.new(0, 200, 0, 50)
        _TextButton.Position = p32
        _TextButton.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
        _TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextButton.Parent = _ScreenGui

        _TextButton.MouseButton1Click:Connect(p33)

        local _UICorner = Instance.new('UICorner')

        _UICorner.CornerRadius = UDim.new(0, 12)
        _UICorner.Parent = _TextButton

        table.insert(u16, _TextButton)

        local u36 = false
        local u37 = nil
        local u38 = nil
        local u39 = nil

        _TextButton.InputBegan:Connect(function(p40)
            if p40.UserInputType == Enum.UserInputType.Touch then
                u36 = true
                u37 = p40
                u38 = p40.Position
                u39 = _TextButton.Position
            end
        end)
        _TextButton.InputEnded:Connect(function(p41)
            if p41 == u37 then
                u36 = false
            end
        end)
        _TextButton.InputChanged:Connect(function(p42)
            if u36 and p42.UserInputType == Enum.UserInputType.Touch then
                local v43 = p42.Position - u38
                local v44, v45, v46 = ipairs(u16)

                while true do
                    local v47

                    v46, v47 = v44(v45, v46)

                    if v46 == nil then
                        break
                    end

                    v47.Position = UDim2.new(v47.Position.X.Scale, u39.X.Offset + v43.X, v47.Position.Y.Scale, u39.Y.Offset + v43.Y)
                end

                u29()
            end
        end)
    end

    u17 = Instance.new('Frame')
    u17.Name = 'BackgroundFrame'
    u17.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    u17.BackgroundTransparency = 0
    u17.BorderSizePixel = 0
    u17.ZIndex = 1
    u17.Parent = _ScreenGui

    local _UICorner2 = Instance.new('UICorner')

    _UICorner2.CornerRadius = UDim.new(0, 12)
    _UICorner2.Parent = u17

    v48('FrontflipButton', 'Frontflip', UDim2.new(0.1, 0, 0.2, 0), zeezyFrontflip)
    v48('BackflipButton', 'Backflip', UDim2.new(0.1, 0, 0.28, 0), zeezyBackflip)
    v48('AirjumpButton', 'Airjump', UDim2.new(0.1, 0, 0.36, 0), zeezyAirjump)
    u29()
    print(v2 .. ' ' .. v1 .. ' loaded successfully')
    print('made by astraoutlight on discord')

    local _Sound2 = Instance.new('Sound', workspace)

    _Sound2.PlaybackSpeed = 1.5
    _Sound2.Volume = 0.15
    _Sound2.SoundId = 'rbxassetid://170765130'
    _Sound2.PlayOnRemove = true

    _Sound2:Destroy()
    game.StarterGui:SetCore('SendNotification', {
        Title = 'feFlip',
        Text = 'feFlip loaded successfully!',
        Icon = 'rbxassetid://505845268',
        Duration = 5,
        Button1 = 'Bet',
    })
end
