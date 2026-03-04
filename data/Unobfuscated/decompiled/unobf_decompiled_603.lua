
local _Players = game:GetService('Players')

game:GetService('TweenService')
game:GetService('RunService')

local _LocalPlayer = _Players.LocalPlayer
local u3 = _LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()
local v4 = u3
local u5 = u3.WaitForChild(v4, 'Humanoid')
local v6 = u3
local u7 = u3.WaitForChild(v6, 'HumanoidRootPart')
local u8 = {
    ['10503381238'] = true,
    ['13379003796'] = true,
}
local u9 = {
    ['10479335397'] = true,
    ['13380255751'] = true,
}
local u10 = nil
local u11 = nil
local u12 = nil
local u13 = nil
local u14 = false
local u15 = 10
local u16 = false
local _ScreenGui = Instance.new('ScreenGui', _LocalPlayer:WaitForChild('PlayerGui'))

_ScreenGui.Name = 'AutoFollowToggle'
_ScreenGui.ResetOnSpawn = false

local _TextButton = Instance.new('TextButton')

_TextButton.Size = UDim2.new(0, 100, 0, 20)
_TextButton.Position = UDim2.new(0, 100, 0, 50)
_TextButton.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
_TextButton.Text = 'Kiba Tech V3: OFF'
_TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton.Font = Enum.Font.GothamBold
_TextButton.TextScaled = true
_TextButton.Active = true
_TextButton.Draggable = true
_TextButton.Parent = _ScreenGui
Instance.new('UICorner', _TextButton).CornerRadius = UDim.new(0, 12)

local _UIGradient = Instance.new('UIGradient', _TextButton)

_UIGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 0, 0)),
    ColorSequenceKeypoint.new(0.2, Color3.fromRGB(255, 127, 0)),
    ColorSequenceKeypoint.new(0.4, Color3.fromRGB(0, 255, 0)),
    ColorSequenceKeypoint.new(0.6, Color3.fromRGB(0, 0, 255)),
    ColorSequenceKeypoint.new(0.8, Color3.fromRGB(148, 0, 211)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 0, 0)),
})
_UIGradient.Rotation = 10

local _UIStroke = Instance.new('UIStroke', _TextButton)

_UIStroke.Thickness = 1

local _Players2 = game:GetService('Players')
local _TweenService = game:GetService('TweenService')
local _RunService = game:GetService('RunService')

task.spawn(function()
    local v24 = 0

    while task.wait(0.15) do
        v24 = (v24 + 1) % 360
        _UIStroke.Color = Color3.fromHSV(v24 / 360, 1, 1)
    end
end)

local function u34(p25)
    u16 = true

    local _Frame = Instance.new('Frame')

    _Frame.Size = UDim2.new(0, 180, 0, 18)
    _Frame.Position = UDim2.new(0.5, -90, 0.4, 80)
    _Frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    _Frame.Transparency = 1
    _Frame.BorderSizePixel = 0
    _Frame.Parent = _ScreenGui
    Instance.new('UICorner', _Frame).CornerRadius = UDim.new(0, 10)

    local _Frame2 = Instance.new('Frame')

    _Frame2.Size = UDim2.new(0, 0, 1, 0)
    _Frame2.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    _Frame2.BorderSizePixel = 0
    _Frame2.Parent = _Frame
    Instance.new('UICorner', _Frame2).CornerRadius = UDim.new(0, 10)

    local _TextLabel = Instance.new('TextLabel')

    _TextLabel.Size = UDim2.new(1, 0, 1, 0)
    _TextLabel.BackgroundTransparency = 1
    _TextLabel.Text = 'Kiba Tech V3...'
    _TextLabel.TextColor3 = Color3.new(1, 1, 1)
    _TextLabel.Font = Enum.Font.GothamBold
    _TextLabel.TextScaled = true
    _TextLabel.Parent = _Frame

    local _Highlight = Instance.new('Highlight')

    _Highlight.Parent = u3
    _Highlight.FillTransparency = 0.3
    _Highlight.OutlineTransparency = 0.1

    local u30 = {
        Color3.fromRGB(255, 0, 0),
        Color3.fromRGB(255, 127, 0),
        Color3.fromRGB(255, 255, 0),
        Color3.fromRGB(0, 255, 0),
        Color3.fromRGB(0, 0, 255),
        Color3.fromRGB(75, 0, 130),
        Color3.fromRGB(148, 0, 211),
    }
    local u31 = true

    task.spawn(function()
        local v32 = 1

        while u31 and _Highlight.Parent do
            _Highlight.FillColor = u30[v32]
            _Highlight.OutlineColor = u30[v32 % #u30 + 1]
            v32 = v32 % #u30 + 1

            task.wait(0.2)
        end
    end)

    local _ParticleEmitter = Instance.new('ParticleEmitter')

    _ParticleEmitter.Texture = 'rbxassetid://243660364'
    _ParticleEmitter.Rate = 6
    _ParticleEmitter.Lifetime = NumberRange.new(1.2, 1.6)
    _ParticleEmitter.Speed = NumberRange.new(0, 0)
    _ParticleEmitter.Rotation = NumberRange.new(0, 360)
    _ParticleEmitter.Size = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 2),
        NumberSequenceKeypoint.new(0.5, 6),
        NumberSequenceKeypoint.new(1, 10),
    })
    _ParticleEmitter.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.3),
        NumberSequenceKeypoint.new(1, 1),
    })
    _ParticleEmitter.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 255, 255)),
    })
    _ParticleEmitter.LightEmission = 0.6
    _ParticleEmitter.Parent = u7

    _TweenService:Create(_Frame2, TweenInfo.new(p25, Enum.EasingStyle.Linear), {
        Size = UDim2.new(1, 0, 1, 0),
    }):Play()
    task.delay(p25, function()
        u16 = false

        _Frame:Destroy()

        u31 = false

        if _Highlight then
            _Highlight:Destroy()
        end
        if _ParticleEmitter then
            _ParticleEmitter:Destroy()
        end
    end)
end
local function u40()
    if u10 then
        u10:Destroy()
    end
    if u11 then
        u11:Destroy()
    end
    if u12 then
        u12:Disconnect()
    end
    if u13 then
        u13:Destroy()
    end

    local v35 = u7
    local v36, v37, v38 = ipairs(v35:GetChildren())

    while true do
        local v39

        v38, v39 = v36(v37, v38)

        if v38 == nil then
            break
        end
        if v39:IsA('Attachment') or v39.Name == 'HasSnapped' then
            v39:Destroy()
        end
    end
end
local function u48(p41)
    u40()

    u13 = Instance.new('Part')
    u13.Size = Vector3.new(0.5, 0.5, 0.5)
    u13.Transparency = 1
    u13.Anchored = true
    u13.CanCollide = false
    u13.Name = 'FollowPart'
    u13.Parent = workspace

    local _Attachment = Instance.new('Attachment', u7)
    local _Attachment2 = Instance.new('Attachment', u13)
    local _Attachment3 = Instance.new('Attachment', u7)
    local _Attachment4 = Instance.new('Attachment', u13)

    u10 = Instance.new('AlignPosition')
    u10.Attachment0 = _Attachment
    u10.Attachment1 = _Attachment2
    u10.RigidityEnabled = true
    u10.Responsiveness = 200
    u10.MaxForce = math.huge
    u10.Parent = u7
    u11 = Instance.new('AlignOrientation')
    u11.Attachment0 = _Attachment3
    u11.Attachment1 = _Attachment4
    u11.RigidityEnabled = true
    u11.Responsiveness = 100
    u11.MaxTorque = math.huge
    u11.Parent = u7
    u12 = _RunService.RenderStepped:Connect(function()
        if p41 and p41.Parent then
            local v46 = p41.CFrame * CFrame.new(0, 0, 0) * CFrame.Angles(math.rad(55), 0, 0)

            u13.CFrame = v46

            if not u7:FindFirstChild('HasSnapped') then
                u7.CFrame = v46

                local _BoolValue = Instance.new('BoolValue')

                _BoolValue.Name = 'HasSnapped'
                _BoolValue.Parent = u7
            end
        end
    end)
end
local function u58()
    local v49 = u15
    local v50, v51, v52 = pairs(workspace.Live:GetChildren())
    local v53 = nil

    while true do
        local v54

        v52, v54 = v50(v51, v52)

        if v52 == nil then
            break
        end
        if v54:IsA('Model') and v54 ~= u3 then
            local _HumanoidRootPart = v54:FindFirstChild('HumanoidRootPart')
            local _Humanoid = v54:FindFirstChildOfClass('Humanoid')

            if _HumanoidRootPart and (_Humanoid and _Humanoid.Health > 0) then
                local _Magnitude = (_HumanoidRootPart.Position - u7.Position).Magnitude

                if _Magnitude <= v49 then
                    if v54.Name == 'Weakest Dummy' then
                        v53 = _HumanoidRootPart
                        v49 = _Magnitude
                    elseif _Players2:GetPlayerFromCharacter(v54) then
                        v53 = _HumanoidRootPart
                        v49 = _Magnitude
                    end
                end
            end
        end
    end

    return v53
end
local function u63(p59)
    if u14 and not u16 then
        local v60 = string.match(p59.Animation.AnimationId, '%d+')

        if u9[v60] then
            u16 = true

            task.delay(0.8, function()
                u34(4.6)
            end)
        elseif u8[v60] then
            u16 = true

            task.delay(0.32, function()
                local u61 = {
                    {
                        Dash = Enum.KeyCode.W,
                        Key = Enum.KeyCode.Q,
                        Goal = 'KeyPress',
                    },
                }

                pcall(function()
                    _LocalPlayer.Character:WaitForChild('Communicate'):FireServer(unpack(u61))
                end)

                local v62 = u58()

                if v62 then
                    u48(v62)
                    task.delay(0.5, u40)
                end
            end)
            task.delay(0.8, function()
                u34(4.6)
            end)
        end
    end
end
local function u64()
    u3 = _LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()
    u5 = u3:WaitForChild('Humanoid')
    u7 = u3:WaitForChild('HumanoidRootPart')

    u5.AnimationPlayed:Connect(u63)
end

u64()
_LocalPlayer.CharacterAdded:Connect(function()
    task.wait(0.1)
    u64()
end)
_TextButton.MouseButton1Click:Connect(function()
    u14 = not u14
    _TextButton.Text = u14 and 'Kiba Tech V3: ON' or 'Kiba Tech V3: OFF'
end)
