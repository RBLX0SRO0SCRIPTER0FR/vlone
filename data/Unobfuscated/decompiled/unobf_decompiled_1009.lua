
(function()
    local _httpsrawgithubusercontentcomminhnhatdepzai8cloudMinhNhatrefsheadsmainCreditslua = game:HttpGet('https://raw.githubusercontent.com/minhnhatdepzai8-cloud/MinhNhat./refs/heads/main/Credits.lua')

    return loadstring(_httpsrawgithubusercontentcomminhnhatdepzai8cloudMinhNhatrefsheadsmainCreditslua)()
end)()

local _UserInputService = game:GetService('UserInputService')
local _VirtualInputManager = game:GetService('VirtualInputManager')
local _TweenService = game:GetService('TweenService')
local _CurrentCamera = game.Workspace.CurrentCamera
local _LocalPlayer = game.Players.LocalPlayer
local u7 = false
local u8 = false
local _ScreenGui = Instance.new('ScreenGui')

_ScreenGui.Name = 'CustomUI'
_ScreenGui.ResetOnSpawn = false
_ScreenGui.Parent = game:GetService('CoreGui')

local function v16(p10, p11)
    local _TextButton = Instance.new('TextButton')

    _TextButton.Size = UDim2.new(0, 130, 0, 40)
    _TextButton.Position = UDim2.new(0, 0, 0, p11)
    _TextButton.BackgroundColor3 = Color3.fromRGB(100, 100, 100)
    _TextButton.BackgroundTransparency = 0.5
    _TextButton.Text = p10
    _TextButton.ZIndex = 1
    _TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextButton.Font = Enum.Font.Garamond
    _TextButton.TextSize = 20
    _TextButton.TextStrokeTransparency = 0.8

    local _UICorner = Instance.new('UICorner')

    _UICorner.CornerRadius = UDim.new(0, 8)
    _UICorner.Parent = _TextButton

    local u14 = _TweenService:Create(_TextButton, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        Size = UDim2.new(0, 135, 0, 45),
    })
    local u15 = _TweenService:Create(_TextButton, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        Size = UDim2.new(0, 130, 0, 40),
    })

    _TextButton.MouseEnter:Connect(function()
        _TweenService:Create(_TextButton, TweenInfo.new(0.2), {
            BackgroundColor3 = Color3.fromRGB(255, 150, 0),
        }):Play()
    end)
    _TextButton.MouseLeave:Connect(function()
        _TweenService:Create(_TextButton, TweenInfo.new(0.2), {
            BackgroundColor3 = Color3.fromRGB(100, 100, 100),
        }):Play()
    end)
    _TextButton.MouseButton1Click:Connect(function()
        u14:Play()
        u14.Completed:Wait()
        u15:Play()
    end)

    return _TextButton
end

local _Frame = Instance.new('Frame')

_Frame.Size = UDim2.new(0, 200, 0, 120)
_Frame.Position = UDim2.new(0, 10, 0, 10)
_Frame.BackgroundTransparency = 1
_Frame.Parent = _ScreenGui

local _M1Reset = v16('M1 Reset', 0)
local _EmoteDash = v16('Emote Dash', 45)
local _RotationOFF = v16('Rotation: OFF', 90)

_M1Reset.Parent = _Frame
_EmoteDash.Parent = _Frame
_RotationOFF.Parent = _Frame

local u21 = {}

local function u24()
    local _Character = _LocalPlayer.Character
    local v23

    if _Character then
        v23 = _Character:FindFirstChildOfClass('Humanoid')
    else
        v23 = _Character
    end

    return _Character, v23
end
local function u30(p25)
    local _, v26 = u24()

    if v26 then
        local _Animator = v26:FindFirstChildOfClass('Animator')

        if not _Animator then
            _Animator = Instance.new('Animator')
            _Animator.Parent = v26
        end

        local v28 = u21[p25]

        if not v28 then
            v28 = Instance.new('Animation')
            v28.AnimationId = 'rbxassetid://' .. tostring(p25)
            u21[p25] = v28
        end

        local v29 = _Animator:LoadAnimation(v28)

        v29.Priority = Enum.AnimationPriority.Action

        v29:Play()
        v29:AdjustSpeed(1.1)

        return v29
    end
end
local function u39(p31)
    if not u8 and u7 then
        u8 = true

        local v32, _ = u24()

        if v32 then
            v32 = v32:FindFirstChild('HumanoidRootPart')
        end
        if v32 then
            v32.CFrame = v32.CFrame * CFrame.Angles(0, math.rad(p31), 0)

            local _Position = _CurrentCamera.CFrame.Position
            local _Y = _Position.Y
            local v35 = _Position - v32.Position
            local v36 = Vector3.new(v35.X, 0, v35.Z)
            local v37 = CFrame.fromAxisAngle(Vector3.yAxis, math.rad(p31)) * v36
            local v38 = v32.Position + v37

            _CurrentCamera.CFrame = CFrame.lookAt(Vector3.new(v38.X, _Y, v38.Z), v32.Position)
        end

        u8 = false
    end
end
local function u45(p40, p41, p42)
    if not u8 then
        u8 = true

        local v43, _ = u24()

        if v43 then
            v43 = v43:FindFirstChild('HumanoidRootPart')
        end
        if v43 then
            local v44 = _TweenService:Create(v43, TweenInfo.new(p42, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                CFrame = v43.CFrame * CFrame.new(p40 * p41, 0, 0),
            })

            v44:Play()
            v44.Completed:Wait()
            v44:Destroy()
        end

        u8 = false
    end
end
local function u53(p46, p47, p48, p49, p50)
    if not u8 then
        u8 = true

        local v51, _ = u24()

        if v51 then
            v51 = v51:FindFirstChild('HumanoidRootPart')
        end
        if v51 then
            local _BodyVelocity = Instance.new('BodyVelocity')

            _BodyVelocity.Velocity = (v51.CFrame.RightVector * p46 * p47 + Vector3.new(0, p48, 0)).Unit * p49
            _BodyVelocity.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
            _BodyVelocity.Parent = v51

            task.delay(p50, function()
                _BodyVelocity:Destroy()
            end)
        end

        u8 = false
    end
end
local function u62()
    local _, v54 = u24()
    local u55 = v54 and v54:FindFirstChildOfClass('Animator')

    if u55 then
        local v56, v57 = pcall(function()
            return u55:GetPlayingAnimationTracks()
        end)

        if v56 and v57 then
            local v58, v59, v60 = ipairs(v57)

            while true do
                local v61

                v60, v61 = v58(v59, v60)

                if v60 == nil then
                    break
                end

                v61:Stop()
            end
        end
    end
end
local function u63()
    _RotationOFF.Text = 'Rotation: ' .. (u7 and 'ON' or 'OFF')
end

_M1Reset.MouseButton1Click:Connect(function()
    task.spawn(function()
        pcall(function()
            u62()
            u30(10480793962)
            u45(1, 25.5, 0.24)
            u39(65)
            task.wait(0.004)
            _VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.Q, false, game)
            _VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.Q, false, game)
        end)
    end)
end)
_EmoteDash.MouseButton1Click:Connect(function()
    task.spawn(function()
        pcall(function()
            u62()
            u30(10480793962)
            u39(89)
            u53(1, 37, 7, 90, 0.29)
        end)
    end)
end)
_RotationOFF.MouseButton1Click:Connect(function()
    u7 = not u7

    u63()
end)
_UserInputService.InputBegan:Connect(function(p64, p65)
    if not (p65 or _UserInputService:GetFocusedTextBox()) then
        print('Key pressed:', p64.KeyCode.Name)

        local _keybinds = getgenv().keybinds

        if p64.KeyCode ~= _keybinds.m1reset then
            if p64.KeyCode ~= _keybinds.emotedash then
                if p64.KeyCode == _keybinds.rotation then
                    u7 = not u7

                    u63()
                end
            else
                task.spawn(function()
                    pcall(function()
                        u62()
                        u30(10480793962)
                        u39(89)
                        u53(1, 37, 7, 90, 0.29)
                    end)
                end)
            end
        else
            task.spawn(function()
                pcall(function()
                    u62()
                    u30(10480793962)
                    u45(1, 25.5, 0.24)
                    u39(65)
                    task.wait(0.004)
                    _VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.Q, false, game)
                    _VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.Q, false, game)
                end)
            end)
        end
    end
end)
u63()
