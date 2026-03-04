
loadstring(game:HttpGet('https://raw.githubusercontent.com/hellohellohell012321/discordpopup/main/discordpopup.lua', true))()
loadstring(game:HttpGet('https://raw.githubusercontent.com/BocusLuke/UI/main/STX/Module.Lua'))()

local v1 = loadstring(game:HttpGet('https://raw.githubusercontent.com/BocusLuke/UI/main/STX/Client.Lua'))()

for _ = 1, 3 do
    v1:Notify({
        Title = 'CREDITS TO ANTHONYISNTHERE',
        Description = 'they made the fling function, i just made it a gui :3',
    }, {
        OutlineColor = Color3.fromRGB(80, 80, 80),
        Time = 8,
        Type = 'default',
    })
end

local u2 = {
    ['1'] = Instance.new('ScreenGui', game:GetService('CoreGui')),
}

u2['2'] = Instance.new('Frame', u2['1'])
u2['2'].BorderSizePixel = 0
u2['2'].BackgroundColor3 = Color3.fromRGB(254, 199, 255)
u2['2'].Size = UDim2.new(0, 316, 0, 128)
u2['2'].Position = UDim2.new(0.5, -150, 0.5, -50)
u2['2'].BorderColor3 = Color3.fromRGB(254, 255, 255)
u2['3'] = Instance.new('LocalScript', u2['2'])
u2['3'].Name = 'Drag'
u2['4'] = Instance.new('UICorner', u2['2'])
u2['4'].CornerRadius = UDim.new(0, 4)
u2['5'] = Instance.new('ImageLabel', u2['2'])
u2['5'].BorderSizePixel = 0
u2['5'].BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u2['5'].Image = 'rbxassetid://97587406223179'
u2['5'].Size = UDim2.new(0, 316, 0, 142)
u2['5'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u2['5'].LayoutOrder = -6
u2['5'].Position = UDim2.new(0, 0, -0.10938, 0)
u2['6'] = Instance.new('UICorner', u2['5'])
u2['6'].CornerRadius = UDim.new(0, 4)
TextBox = Instance.new('TextBox', u2['5'])
TextBox.CursorPosition = -1
TextBox.PlaceholderColor3 = Color3.fromRGB(255, 255, 255)
TextBox.BorderSizePixel = 0
TextBox.TextWrapped = true
TextBox.TextTransparency = 0.41
TextBox.TextScaled = true
TextBox.BackgroundColor3 = Color3.fromRGB(113, 27, 255)
TextBox.FontFace = Font.new('rbxasset://fonts/families/ComicNeueAngular.json', Enum.FontWeight.Bold, Enum.FontStyle.Normal)
TextBox.PlaceholderText = 'shortened name/display'
TextBox.Size = UDim2.new(0.91611, -20, 0.30417, -10)
TextBox.Position = UDim2.new(0, 23, 0, 47)
TextBox.Text = ''
TextBox.LayoutOrder = 8
TextBox.BackgroundTransparency = 0.2
u2['8'] = Instance.new('UICorner', TextBox)
u2['8'].CornerRadius = UDim.new(0, 2)
TextButton = Instance.new('TextButton', u2['5'])
TextButton.TextWrapped = true
TextButton.BorderSizePixel = 0
TextButton.TextSize = 28
TextButton.TextColor3 = Color3.fromRGB(255, 252, 240)
TextButton.BackgroundColor3 = Color3.fromRGB(255, 232, 204)
TextButton.FontFace = Font.new('rbxasset://fonts/families/Nunito.json', Enum.FontWeight.Bold, Enum.FontStyle.Normal)
TextButton.Size = UDim2.new(0.43089, -20, 0.28766, -10)
TextButton.BackgroundTransparency = 0.2
TextButton.LayoutOrder = 5
TextButton.Text = 'banish >:3'
TextButton.Position = UDim2.new(0.28447, 10, 0.64896, 0)
u2.a = Instance.new('UICorner', TextButton)
u2.a.CornerRadius = UDim.new(0, 2)
u2.b = Instance.new('LocalScript', TextButton)
u2.b.Name = 'RGB_Script'
u2.c = Instance.new('TextLabel', u2['5'])
u2.c.TextWrapped = true
u2.c.TextStrokeTransparency = 0.73
u2.c.BorderSizePixel = 0
u2.c.TextScaled = true
u2.c.BackgroundColor3 = Color3.fromRGB(0, 151, 255)
u2.c.TextSize = 14
u2.c.FontFace = Font.new('rbxasset://fonts/families/SourceSansPro.json', Enum.FontWeight.Bold, Enum.FontStyle.Normal)
u2.c.TextColor3 = Color3.fromRGB(255, 255, 255)
u2.c.BackgroundTransparency = 0.3
u2.c.Size = UDim2.new(0, 316, 0, 34)
u2.c.BorderColor3 = Color3.fromRGB(0, 0, 0)
u2.c.Text = 'kawaii                fling !!1'
u2.c.Name = 'title1'
u2.d = Instance.new('UICorner', u2.c)
u2.d.CornerRadius = UDim.new(0, 4)
u2.e = Instance.new('TextLabel', u2['5'])
u2.e.TextWrapped = true
u2.e.TextStrokeTransparency = 0.73
u2.e.BorderSizePixel = 0
u2.e.TextScaled = true
u2.e.BackgroundColor3 = Color3.fromRGB(174, 255, 255)
u2.e.TextSize = 38
u2.e.FontFace = Font.new('rbxassetid://12187607722', Enum.FontWeight.Regular, Enum.FontStyle.Normal)
u2.e.TextColor3 = Color3.fromRGB(255, 255, 255)
u2.e.BackgroundTransparency = 1
u2.e.Size = UDim2.new(0, 102, 0, 48)
u2.e.BorderColor3 = Color3.fromRGB(0, 0, 0)
u2.e.Text = 'freaky'
u2.e.Name = 'freaky'
u2.e.Position = UDim2.new(0.31295, 0, -0.06954, 0)
u2.f = Instance.new('UICorner', u2.e)
u2.f.CornerRadius = UDim.new(0, 4)
u2['10'] = Instance.new('TextButton', u2['2'])
u2['10'].TextWrapped = true
u2['10'].BorderSizePixel = 0
u2['10'].TextSize = 12
u2['10'].TextColor3 = Color3.fromRGB(0, 0, 0)
u2['10'].TextScaled = true
u2['10'].BackgroundColor3 = Color3.fromRGB(255, 140, 150)
u2['10'].FontFace = Font.new('rbxasset://fonts/families/SourceSansPro.json', Enum.FontWeight.Bold, Enum.FontStyle.Normal)
u2['10'].Size = UDim2.new(0, 83, 0, 19)
u2['10'].BackgroundTransparency = 0.3
u2['10'].BorderColor3 = Color3.fromRGB(0, 0, 0)
u2['10'].Text = 'look at cute bg !'
u2['10'].Position = UDim2.new(0, 0, 0.85156, 0)
u2['11'] = Instance.new('UICorner', u2['10'])
u2['11'].CornerRadius = UDim.new(0, 2)
u2['12'] = Instance.new('LocalScript', u2['10'])
u2['13'] = Instance.new('LocalScript', u2['10'])

local function v16()
    local __3 = u2['3']
    local _UserInputService = game:GetService('UserInputService')
    local _Parent = __3.Parent
    local u6 = nil
    local u7 = nil
    local u8 = nil
    local u9 = nil

    local function u12(p10)
        local v11 = p10.Position - u8

        _Parent.Position = UDim2.new(u9.X.Scale, u9.X.Offset + v11.X, u9.Y.Scale, u9.Y.Offset + v11.Y)
    end

    _Parent.InputBegan:Connect(function(p13)
        if p13.UserInputType == Enum.UserInputType.MouseButton1 or p13.UserInputType == Enum.UserInputType.Touch then
            u6 = true
            u8 = p13.Position
            u9 = _Parent.Position

            p13.Changed:Connect(function()
                if p13.UserInputState == Enum.UserInputState.End then
                    u6 = false
                end
            end)
        end
    end)
    _Parent.InputChanged:Connect(function(p14)
        if p14.UserInputType == Enum.UserInputType.MouseMovement or p14.UserInputType == Enum.UserInputType.Touch then
            u7 = p14
        end
    end)
    _UserInputService.InputChanged:Connect(function(p15)
        if p15 == u7 and u6 then
            u12(p15)
        end
    end)
end

task.spawn(v16)

local function v24()
    local _b = u2.b

    while wait() do
        _b.Parent.BackgroundColor3 = Color3.new(1, 0, 0)

        for v18 = 0, 255, 10 do
            wait()

            _b.Parent.BackgroundColor3 = Color3.new(1, v18 / 255, 0)
        end
        for v19 = 255, 0, -10 do
            wait()

            _b.Parent.BackgroundColor3 = Color3.new(v19 / 255, 1, 0)
        end
        for v20 = 0, 255, 10 do
            wait()

            _b.Parent.BackgroundColor3 = Color3.new(0, 1, v20 / 255)
        end
        for v21 = 255, 0, -10 do
            wait()

            _b.Parent.BackgroundColor3 = Color3.new(0, v21 / 255, 1)
        end
        for v22 = 0, 255, 10 do
            wait()

            _b.Parent.BackgroundColor3 = Color3.new(v22 / 255, 0, 1)
        end
        for v23 = 255, 0, -10 do
            wait()

            _b.Parent.BackgroundColor3 = Color3.new(1, 0, v23 / 255)
        end
    end
end

task.spawn(v24)

local function v25()
    local _ = u2['12']
end

task.spawn(v25)

local function v34()
    local __13 = u2['13']
    local _ImageLabel = __13.Parent.Parent.ImageLabel

    local function v33()
        local v28 = _ImageLabel
        local v29, v30, v31 = ipairs(v28:GetChildren())

        while true do
            local v32

            v31, v32 = v29(v30, v31)

            if v31 == nil then
                break
            end
            if v32:IsA('TextBox') or (v32:IsA('TextButton') or v32:IsA('TextLabel')) then
                v32.Visible = not v32.Visible
            end
        end
    end

    __13.Parent.MouseButton1Click:Connect(v33)
end

task.spawn(v34)

local _Players = game:GetService('Players')
local _LocalPlayer = _Players.LocalPlayer

local function u44(p37)
    local v38 = p37:lower()

    if v38 == 'all' or v38 == 'others' then
        AllBool = true

        return
    elseif v38 == 'random' then
        local v39 = _Players:GetPlayers()

        if table.find(v39, _LocalPlayer) then
            table.remove(v39, table.find(v39, _LocalPlayer))
        end

        return v39[math.random(#v39)]
    elseif v38 ~= 'random' and (v38 ~= 'all' and v38 ~= 'others') then
        local v40 = next
        local v41, v42 = _Players:GetPlayers()

        while true do
            local v43

            v42, v43 = v40(v41, v42)

            if v42 == nil then
                break
            end
            if v43 ~= _LocalPlayer then
                if v43.Name:lower():match('^' .. v38) then
                    return v43
                end
                if v43.DisplayName:lower():match('^' .. v38) then
                    return v43
                end
            end
        end
    end
end
local function u48(p45, p46, p47)
    game:GetService('StarterGui'):SetCore('SendNotification', {
        Title = p45,
        Text = p46,
        Duration = p47,
    })
end
local function u74(p49)
    local _Character = _LocalPlayer.Character
    local u51

    if _Character then
        u51 = _Character:FindFirstChildOfClass('Humanoid')
    else
        u51 = _Character
    end

    local u52

    if u51 then
        u52 = u51.RootPart
    else
        u52 = u51
    end

    local _Character2 = p49.Character
    local u54 = nil
    local v55 = nil
    local v56 = nil
    local v57 = nil
    local u58

    if _Character2:FindFirstChildOfClass('Humanoid') then
        u58 = _Character2:FindFirstChildOfClass('Humanoid')
    else
        u58 = nil
    end
    if u58 and u58.RootPart then
        u54 = u58.RootPart
    end
    if _Character2:FindFirstChild('Head') then
        v55 = _Character2.Head
    end
    if _Character2:FindFirstChildOfClass('Accessory') then
        v56 = _Character2:FindFirstChildOfClass('Accessory')
    end
    if v56 and v56:FindFirstChild('Handle') then
        v57 = v56.Handle
    end
    if _Character and (u51 and u52) then
        if u52.Velocity.Magnitude < 50 then
            getgenv().OldPos = u52.CFrame
        end
        if u58 and (u58.Sit and not AllBool) then
            return u48('Error Occurred', 'Targeting is sitting', 5)
        end
        if v55 then
            workspace.CurrentCamera.CameraSubject = v55
        elseif v55 or not v57 then
            if u58 and u54 then
                workspace.CurrentCamera.CameraSubject = u58
            end
        else
            workspace.CurrentCamera.CameraSubject = v57
        end
        if not _Character2:FindFirstChildWhichIsA('BasePart') then
            return
        end

        local function u62(p59, p60, p61)
            u52.CFrame = CFrame.new(p59.Position) * p60 * p61

            _Character:SetPrimaryPartCFrame(CFrame.new(p59.Position) * p60 * p61)

            u52.Velocity = Vector3.new(90000000, 900000000, 90000000)
            u52.RotVelocity = Vector3.new(900000000, 900000000, 900000000)
        end
        local function v67(p63)
            local v64 = tick()
            local v65 = 2
            local v66 = 0

            while u52 and u58 do
                if p63.Velocity.Magnitude >= 50 then
                    u62(p63, CFrame.new(0, 1.5, u58.WalkSpeed), CFrame.Angles(math.rad(90), 0, 0))
                    task.wait()
                    u62(p63, CFrame.new(0, -1.5, -u58.WalkSpeed), CFrame.Angles(0, 0, 0))
                    task.wait()
                    u62(p63, CFrame.new(0, 1.5, u58.WalkSpeed), CFrame.Angles(math.rad(90), 0, 0))
                    task.wait()
                    u62(p63, CFrame.new(0, 1.5, u54.Velocity.Magnitude / 1.25), CFrame.Angles(math.rad(90), 0, 0))
                    task.wait()
                    u62(p63, CFrame.new(0, -1.5, -u54.Velocity.Magnitude / 1.25), CFrame.Angles(0, 0, 0))
                    task.wait()
                    u62(p63, CFrame.new(0, 1.5, u54.Velocity.Magnitude / 1.25), CFrame.Angles(math.rad(90), 0, 0))
                    task.wait()
                    u62(p63, CFrame.new(0, -1.5, 0), CFrame.Angles(math.rad(90), 0, 0))
                    task.wait()
                    u62(p63, CFrame.new(0, -1.5, 0), CFrame.Angles(0, 0, 0))
                    task.wait()
                    u62(p63, CFrame.new(0, -1.5, 0), CFrame.Angles(math.rad(-90), 0, 0))
                    task.wait()
                    u62(p63, CFrame.new(0, -1.5, 0), CFrame.Angles(0, 0, 0))
                    task.wait()
                else
                    v66 = v66 + 100

                    u62(p63, CFrame.new(0, 1.5, 0) + u58.MoveDirection * p63.Velocity.Magnitude / 1.25, CFrame.Angles(math.rad(v66), 0, 0))
                    task.wait()
                    u62(p63, CFrame.new(0, -1.5, 0) + u58.MoveDirection * p63.Velocity.Magnitude / 1.25, CFrame.Angles(math.rad(v66), 0, 0))
                    task.wait()
                    u62(p63, CFrame.new(2.25, 1.5, -2.25) + u58.MoveDirection * p63.Velocity.Magnitude / 1.25, CFrame.Angles(math.rad(v66), 0, 0))
                    task.wait()
                    u62(p63, CFrame.new(-2.25, -1.5, 2.25) + u58.MoveDirection * p63.Velocity.Magnitude / 1.25, CFrame.Angles(math.rad(v66), 0, 0))
                    task.wait()
                    u62(p63, CFrame.new(0, 1.5, 0) + u58.MoveDirection, CFrame.Angles(math.rad(v66), 0, 0))
                    task.wait()
                    u62(p63, CFrame.new(0, -1.5, 0) + u58.MoveDirection, CFrame.Angles(math.rad(v66), 0, 0))
                    task.wait()
                end
                if p63.Velocity.Magnitude > 500 or (p63.Parent ~= p49.Character or (p49.Parent ~= _Players or (not p49.Character == _Character2 or (u58.Sit or (u51.Health <= 0 or tick() > v64 + v65))))) then
                    break
                end
            end
        end

        workspace.FallenPartsDestroyHeight = 0 / 0

        local _BodyVelocity = Instance.new('BodyVelocity')

        _BodyVelocity.Name = 'EpixVel'
        _BodyVelocity.Parent = u52
        _BodyVelocity.Velocity = Vector3.new(900000000, 900000000, 900000000)
        _BodyVelocity.MaxForce = Vector3.new(1 / 0, 1 / 0, 1 / 0)

        u51:SetStateEnabled(Enum.HumanoidStateType.Seated, false)

        if u54 and v55 then
            if (u54.CFrame.p - v55.CFrame.p).Magnitude <= 5 then
                v67(u54)
            else
                v67(v55)
            end
        elseif u54 and not v55 then
            v67(u54)
        elseif u54 or not v55 then
            if u54 or (v55 or not (v56 and v57)) then
                return u48('Error Occurred', 'Target is missing everything', 5)
            end

            v67(v57)
        else
            v67(v55)
        end

        _BodyVelocity:Destroy()
        u51:SetStateEnabled(Enum.HumanoidStateType.Seated, true)

        workspace.CurrentCamera.CameraSubject = u51

        repeat
            u52.CFrame = getgenv().OldPos * CFrame.new(0, 0.5, 0)

            local v69 = _Character

            _Character.SetPrimaryPartCFrame(v69, getgenv().OldPos * CFrame.new(0, 0.5, 0))

            local v70 = u51

            u51.ChangeState(v70, 'GettingUp')

            local v71 = _Character

            table.foreach(_Character.GetChildren(v71), function(_, p72)
                if p72:IsA('BasePart') then
                    local v73 = Vector3.new()

                    p72.RotVelocity = Vector3.new()
                    p72.Velocity = v73
                end
            end)
            task.wait()
        until (u52.Position - getgenv().OldPos.p).Magnitude < 25

        workspace.FallenPartsDestroyHeight = getgenv().FPDH
    end
end

TextButton.MouseButton1Click:Connect(function()
    local v75 = u44(TextBox.Text)

    if v75 and v75 ~= _LocalPlayer then
        if v75.UserId == 1414978355 then
            u48('Error Occurred', 'This user is whitelisted! (Owner)', 5)
        else
            u74(v75)
        end
    else
        u48('Error Occurred', 'Username Invalid or you are targeting yourself', 5)
    end
end)

return u2['1'], require
