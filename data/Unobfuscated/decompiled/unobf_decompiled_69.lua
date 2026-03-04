
local _LocalPlayer = game:GetService('Players').LocalPlayer
local _Character = _LocalPlayer.Character
local v3 = _LocalPlayer:GetMouse()
local _TweenService = game:GetService('TweenService')
local _RunService = game:GetService('RunService')
local _TextChatService = game:GetService('TextChatService')
local u7 = false
local u8 = nil

local function v10(p9)
    _TextChatService.TextChannels.RBXGeneral:SendAsync(p9)
end

v10('Made by vesersus')

local function v17(p11, p12, p13, p14, p15)
    local v16

    if p15 then
        v16 = _TweenService:Create(p11, TweenInfo.new(p12, Enum.EasingStyle.Linear), p13)
    else
        v16 = _TweenService:Create(p11, TweenInfo.new(p12), p13)
    end

    v16:Play()

    if p14 == true then
        v16.Completed:Wait()
    end
end
local function v35(p18, p19, p20, p21, p22)
    if p19 and p20 then
        p19.Name = p18

        if p19:IsA('Accessory') then
            p19 = p19.Handle
        end

        p19.Locked = true

        local v23, v24, v25 = ipairs(p19:GetDescendants())

        while true do
            local v26

            v25, v26 = v23(v24, v25)

            if v25 == nil then
                break
            end
            if v26:IsA('Weld') and (v26.Part0 == p19 or v26.Part1 == p19) then
                v26:Destroy()
            end
        end

        if p22 then
            p19.Parent.Parent = workspace
        end
        if p21 then
            local v27, v28, v29 = ipairs(p19:GetChildren())

            while true do
                local v30

                v29, v30 = v27(v28, v29)

                if v29 == nil then
                    break
                end
                if v30:IsA('Mesh') or v30:IsA('SpecialMesh') then
                    v30:Destroy()
                end
            end
        end

        local _Attachment = Instance.new('Attachment', p19)
        local _Attachment2 = Instance.new('Attachment', p20)
        local _AlignPosition = Instance.new('AlignPosition', p19)
        local _AlignOrientation = Instance.new('AlignOrientation', p19)

        _Attachment.Name = p18
        _Attachment.Position = Vector3.new(0, 0, 0)
        _Attachment.Rotation = Vector3.new(0, 0, 0)
        _Attachment2.Name = p18
        _Attachment2.Rotation = Vector3.new(0, 0, 0)
        _Attachment2.Position = Vector3.new(0, 0, 0)
        _AlignPosition.Attachment0 = _Attachment
        _AlignPosition.Attachment1 = _Attachment2
        _AlignPosition.RigidityEnabled = false
        _AlignPosition.ReactionForceEnabled = false
        _AlignPosition.ApplyAtCenterOfMass = true
        _AlignPosition.MaxForce = math.huge
        _AlignPosition.MaxVelocity = math.huge
        _AlignPosition.Responsiveness = math.huge
        _AlignOrientation.Attachment0 = _Attachment
        _AlignOrientation.Attachment1 = _Attachment2
        _AlignOrientation.ReactionTorqueEnabled = false
        _AlignOrientation.PrimaryAxisOnly = false
        _AlignOrientation.MaxTorque = math.huge
        _AlignOrientation.MaxAngularVelocity = math.huge
        _AlignOrientation.Responsiveness = math.huge

        return _Attachment2
    end
    if p19 then
        warn('AlignPart not found for:', p18)
    else
        warn('Could not find Part:', p18)
    end
end

v10('-gh 76242375946213 76242375946213 76242375946213 76242375946213 76242375946213 76242375946213 76242375946213 15423891776')
task.wait(3)
v10('-net')
task.wait(0.5)

local _Model = Instance.new('Model', workspace)
local _Part = Instance.new('Part', _Model)
local _Humanoid = Instance.new('Humanoid', _Model)
local _Part2 = Instance.new('Part', _Model)
local _Part3 = Instance.new('Part', _Model)
local _Part4 = Instance.new('Part', _Model)
local _Part5 = Instance.new('Part', _Model)
local _Part6 = Instance.new('Part', _Model)
local _Part7 = Instance.new('Part', _Model)
local _Motor6D = Instance.new('Motor6D', _Part)
local _Motor6D2 = Instance.new('Motor6D', _Part6)
local _Motor6D3 = Instance.new('Motor6D', _Part4)
local _Motor6D4 = Instance.new('Motor6D', _Part2)
local _Motor6D5 = Instance.new('Motor6D', _Part7)
local _Motor6D6 = Instance.new('Motor6D', _Part5)
local v51 = 1

_Part.Name = 'HumanoidRootPart'
_Part.Size = Vector3.new(2, 2, 1)
_Part.CanCollide = false
_Part.Transparency = v51
_Part.Massless = true
_Humanoid.WalkSpeed = 2

local u52 = true
local u53 = false
local u54 = false

local function u57(p55)
    local _Animation = Instance.new('Animation', workspace)

    _Animation.AnimationId = p55

    if u8 then
        u8:Stop()
    end

    u8 = _Humanoid:LoadAnimation(_Animation)

    u8:Play()
    _Animation:Destroy()

    u8.Looped = u7

    return u8
end

_RunService.RenderStepped:Connect(function()
    if _Model and (_Character and _Part) then
        local v58 = _Model
        local v59, v60, v61 = ipairs(v58:GetChildren())

        while true do
            local v62

            v61, v62 = v59(v60, v61)

            if v61 == nil then
                break
            end
            if v62:IsA('BasePart') then
                v62.CanCollide = false
            end
        end

        if u52 then
            _Part.CFrame = _Character:WaitForChild('HumanoidRootPart').CFrame * CFrame.new(0, 10.5, 10)
        else
            _Humanoid:MoveTo((_Character:WaitForChild('HumanoidRootPart').CFrame * CFrame.new(0, 10.5, 10)).Position)
            print(u53, u54)

            if not (u53 or u54) then
                u53 = true

                if _Part.Velocity.Magnitude <= 0.1 then
                    print('idleing')
                    u57('http://www.roblox.com/asset/?id=180435571').Stopped:Wait()
                else
                    print('walking')
                    u57('http://www.roblox.com/asset/?id=180426354').Stopped:Wait()
                end

                u53 = false
            end
        end
    end
end)

_Part2.Name = 'Head'
_Part2.Size = Vector3.new(1, 1, 1)
_Part2.CanCollide = false
_Part2.Transparency = v51
_Part2.Massless = true
_Part3.Name = 'Torso'
_Part3.Size = Vector3.new(2, 2, 1)
_Part3.CanCollide = false
_Part3.Transparency = v51
_Part3.Massless = true
_Part4.Name = 'Left Arm'
_Part4.Size = Vector3.new(1, 2, 1)
_Part4.CanCollide = false
_Part4.Transparency = v51
_Part4.Massless = true
_Part5.Name = 'Right Arm'
_Part5.Size = Vector3.new(1, 2, 1)
_Part5.CanCollide = false
_Part5.Transparency = v51
_Part5.Massless = true
_Part6.Name = 'Left Leg'
_Part6.Size = Vector3.new(1, 2, 1)
_Part6.CanCollide = false
_Part6.Transparency = v51
_Part6.Massless = true
_Part7.Name = 'Right Leg'
_Part7.Size = Vector3.new(1, 2, 1)
_Part7.CanCollide = false
_Part7.Transparency = v51
_Part7.Massless = true
_Motor6D.Part0 = _Part
_Motor6D.Part1 = _Part3
_Motor6D.C0 = CFrame.new(0, 0, 0) * CFrame.Angles(math.rad(-90), math.rad(180), math.rad(0))
_Motor6D.C1 = CFrame.new(0, 0, 0) * CFrame.Angles(math.rad(-90), math.rad(-180), math.rad(0))
_Motor6D2.Part0 = _Part3
_Motor6D2.Part1 = _Part6
_Motor6D2.C0 = CFrame.new(-1, -1, 0) * CFrame.Angles(math.rad(0), math.rad(-90), math.rad(0))
_Motor6D2.C1 = CFrame.new(-0.5, 1, 0) * CFrame.Angles(math.rad(0), math.rad(-90), math.rad(0))
_Motor6D3.Part0 = _Part3
_Motor6D3.Part1 = _Part4
_Motor6D3.C0 = CFrame.new(-1, 0.5, 0) * CFrame.Angles(math.rad(0), math.rad(-90), math.rad(0))
_Motor6D3.C1 = CFrame.new(0.5, 0.5, 0) * CFrame.Angles(math.rad(0), math.rad(-90), math.rad(0))
_Motor6D4.Part0 = _Part3
_Motor6D4.Part1 = _Part2
_Motor6D4.C0 = CFrame.new(0, 1, 0) * CFrame.Angles(math.rad(-90), math.rad(-180), math.rad(0))
_Motor6D4.C1 = CFrame.new(0, -0.5, 0) * CFrame.Angles(math.rad(-90), math.rad(-180), math.rad(0))
_Motor6D5.Part0 = _Part3
_Motor6D5.Part1 = _Part7
_Motor6D5.C0 = CFrame.new(1, -1, 0) * CFrame.Angles(math.rad(0), math.rad(90), math.rad(0))
_Motor6D5.C1 = CFrame.new(0.5, 1, 0) * CFrame.Angles(math.rad(0), math.rad(90), math.rad(0))
_Motor6D6.Part0 = _Part3
_Motor6D6.Part1 = _Part5
_Motor6D6.C0 = CFrame.new(1, 0.5, 0) * CFrame.Angles(math.rad(0), math.rad(90), math.rad(0))
_Motor6D6.C1 = CFrame.new(-0.5, 0.5, 0) * CFrame.Angles(math.rad(0), math.rad(90), math.rad(0))

local v63 = _Model

_Model.ScaleTo(v63, 4.5)

local v64 = _Character
local _Torso1 = v35('Torso1', _Character.WaitForChild(v64, 'Accessory (BIGGESTRIGHTARMPOSSIBLE!!)'), _Part3, false, true)
local v66 = _Character
local _Torso2 = v35('Torso2', _Character.WaitForChild(v66, 'Accessory (BIGGESTRIGHTARMPOSSIBLE!!)'), _Torso1, false, true)
local v68 = _Character
local _Torso3 = v35('Torso3', _Character.WaitForChild(v68, 'Accessory (BIGGESTRIGHTARMPOSSIBLE!!)'), _Torso1, false, true)
local v70 = _Character
local _Head = v35('Head', _Character.WaitForChild(v70, 'Accessory (BiggestHeadWhite)'), _Part2, false, true)
local v72 = _Character
local _LeftArm = v35('LeftArm', _Character.WaitForChild(v72, 'Accessory (BIGGESTRIGHTARMPOSSIBLE!!)'), _Part4, false, true)
local v74 = _Character
local _RightArm = v35('RightArm', _Character.WaitForChild(v74, 'Accessory (BIGGESTRIGHTARMPOSSIBLE!!)'), _Part5, false, true)
local v76 = _Character
local _LeftLeg = v35('LeftLeg', _Character.WaitForChild(v76, 'Accessory (BIGGESTRIGHTARMPOSSIBLE!!)'), _Part6, false, true)
local v78 = _Character
local _RightLeg = v35('RightLeg', _Character.WaitForChild(v78, 'Accessory (BIGGESTRIGHTARMPOSSIBLE!!)'), _Part7, false, true)

_Torso1.Position = Vector3.new(0, 5, 5)
_Torso2.Position = Vector3.new(2.25, 0, 0)
_Torso3.Position = Vector3.new(-2.25, 0, 0)
_Head.Position = Vector3.new(0, 10, 0)
_LeftArm.Position = Vector3.new(-5, 5, -5)
_RightArm.Position = Vector3.new(5, 5, -5)
_LeftLeg.Position = Vector3.new(-5, 5, -5)
_RightLeg.Position = Vector3.new(5, 5, -5)

v17(_Torso1, 2, {
    Position = Vector3.new(0, 0, 0),
    Rotation = Vector3.new(0, 0, 0),
})
v17(_Head, 2, {
    Position = Vector3.new(0, 0, 0),
    Rotation = Vector3.new(0, 0, 0),
})
v17(_LeftArm, 2, {
    Position = Vector3.new(0, 0, 0),
    Rotation = Vector3.new(0, 0, 0),
})
v17(_RightArm, 2, {
    Position = Vector3.new(0, 0, 0),
    Rotation = Vector3.new(0, 0, 0),
})
v17(_LeftLeg, 2, {
    Position = Vector3.new(0, 0, 0),
    Rotation = Vector3.new(0, 0, 0),
})
v17(_RightLeg, 2, {
    Position = Vector3.new(0, 0, 0),
    Rotation = Vector3.new(0, 0, 0),
}, true)
v3.KeyDown:Connect(function(p80)
    if p80 == 'p' then
        local function v84(p81)
            local function v83(p82)
                return math.floor(p82 * 100 + 0.5) / 100
            end

            return string.format('%.2f, %.2f, %.2f', v83(p81.X), v83(p81.Y), v83(p81.Z))
        end

        print('\n\n\n\n')
        print('\n\nTorso1 Position:', v84(_Torso1.Position), '\nTorso Rotation:', v84(_Torso1.Rotation))
        print('\n\nTorso2 Position:', v84(_Torso2.Position), '\nTorso Rotation:', v84(_Torso2.Rotation))
        print('\n\nTorso3 Position:', v84(_Torso3.Position), '\nTorso Rotation:', v84(_Torso3.Rotation))
        print('\n\nLeftArm Position:', v84(_LeftArm.Position), '\nLeftArm Rotation:', v84(_LeftArm.Rotation))
        print('\n\nRightArm Position:', v84(_RightArm.Position), '\nRightArm Rotation:', v84(_RightArm.Rotation))
        print('\n\nLeftLeg Position:', v84(_LeftLeg.Position), '\nLeftLeg Rotation:', v84(_LeftLeg.Rotation))
        print('\n\nRightLeg Position:', v84(_RightLeg.Position), '\nRightLeg Rotation:', v84(_RightLeg.Rotation))
    end
end)

local u85 = {
    _ScreenGui = Instance.new('ScreenGui'),
    _CanvasGroup = Instance.new('CanvasGroup'),
    _UICorner = Instance.new('UICorner'),
    _Frame = Instance.new('Frame'),
    _TextLabel = Instance.new('TextLabel'),
    _TextButton = Instance.new('TextButton'),
    _UIAspectRatioConstraint = Instance.new('UIAspectRatioConstraint'),
    _UIStroke = Instance.new('UIStroke'),
    _TextBox = Instance.new('TextBox'),
    _UIDragDetector = Instance.new('UIDragDetector'),
    _TextBox1 = Instance.new('TextBox'),
    _UIStroke1 = Instance.new('UIStroke'),
    _UIStroke2 = Instance.new('UIStroke'),
    _ScrollingFrame = Instance.new('ScrollingFrame'),
    _UIListLayout = Instance.new('UIListLayout'),
    _TextButton1 = Instance.new('TextButton'),
    _UICorner1 = Instance.new('UICorner'),
    _UIStroke3 = Instance.new('UIStroke'),
    _TextButton2 = Instance.new('TextButton'),
    _UICorner4 = Instance.new('UICorner'),
    _TextButton3 = Instance.new('TextButton'),
    _UICorner5 = Instance.new('UICorner'),
}

u85._TextButton2.Font = Enum.Font.SourceSansBold
u85._TextButton2.Text = 'Looped'
u85._TextButton2.TextColor3 = Color3.fromRGB(255, 255, 255)
u85._TextButton2.TextScaled = true
u85._TextButton2.TextSize = 14
u85._TextButton2.ZIndex = 2
u85._TextButton2.TextWrapped = true
u85._TextButton2.AnchorPoint = Vector2.new(0, 0.5)
u85._TextButton2.BackgroundColor3 = Color3.fromRGB(255, 85.0000025331974, 88.00000235438347)
u85._TextButton2.BorderColor3 = Color3.fromRGB(0, 0, 0)
u85._TextButton2.BorderSizePixel = 0
u85._TextButton2.Position = UDim2.new(0.0199999996, 0, 0.5, 0)
u85._TextButton2.Size = UDim2.new(0.200000003, 0, 0.699999988, 0)
u85._TextButton2.Parent = u85._Frame
u85._UICorner4.CornerRadius = UDim.new(0.300000012, 0)
u85._UICorner4.Parent = u85._TextButton2
u85._ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
u85._ScreenGui.Parent = _RunService:IsStudio() and _LocalPlayer.PlayerGui or game:GetService('CoreGui')
u85._CanvasGroup.AnchorPoint = Vector2.new(0.5, 0.5)
u85._CanvasGroup.BackgroundColor3 = Color3.fromRGB(146.00000649690628, 181.0000044107437, 255)
u85._CanvasGroup.BorderColor3 = Color3.fromRGB(0, 0, 0)
u85._CanvasGroup.BorderSizePixel = 0
u85._CanvasGroup.Position = UDim2.new(0.5, 0, 0.5, 0)
u85._CanvasGroup.Size = UDim2.new(0.23848182, 0, 0.280107349, 0)
u85._CanvasGroup.Parent = u85._ScreenGui
u85._UICorner.CornerRadius = UDim.new(0.0299999993, 0)
u85._UICorner.Parent = u85._CanvasGroup
u85._Frame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u85._Frame.BorderColor3 = Color3.fromRGB(0, 0, 0)
u85._Frame.BorderSizePixel = 0
u85._Frame.Size = UDim2.new(1, 0, 0.150000006, 0)
u85._Frame.Parent = u85._CanvasGroup
u85._TextLabel.Font = Enum.Font.SourceSansBold
u85._TextLabel.Text = 'Made by vesersus'
u85._TextLabel.TextColor3 = Color3.fromRGB(146.00000649690628, 181.0000044107437, 255)
u85._TextLabel.TextScaled = true
u85._TextLabel.TextSize = 14
u85._TextLabel.TextWrapped = true
u85._TextLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u85._TextLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
u85._TextLabel.BorderSizePixel = 0
u85._TextLabel.Size = UDim2.new(1, 0, 0.600000024, 0)
u85._TextLabel.Parent = u85._Frame
u85._TextButton.Font = Enum.Font.SourceSansBold
u85._TextButton.Text = 'X'
u85._TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
u85._TextButton.TextScaled = true
u85._TextButton.TextSize = 14
u85._TextButton.TextWrapped = true
u85._TextButton.AnchorPoint = Vector2.new(1, 0)
u85._TextButton.BackgroundColor3 = Color3.fromRGB(255, 85.0000025331974, 88.00000235438347)
u85._TextButton.BorderColor3 = Color3.fromRGB(0, 0, 0)
u85._TextButton.BorderSizePixel = 0
u85._TextButton.Position = UDim2.new(1, 0, 0, 0)
u85._TextButton.Size = UDim2.new(0, 200, 1, 0)
u85._TextButton.Parent = u85._Frame

u85._TextButton.MouseButton1Click:Connect(function()
    u85._ScreenGui:Destroy()
end)

u85._UIAspectRatioConstraint.DominantAxis = Enum.DominantAxis.Height
u85._UIAspectRatioConstraint.Parent = u85._TextButton
u85._UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
u85._UIStroke.Color = Color3.fromRGB(118.00000816583633, 147.00000643730164, 206.000018119812)
u85._UIStroke.Thickness = 5
u85._UIStroke.Parent = u85._Frame
u85._TextBox1.Font = Enum.Font.SourceSansBold
u85._TextBox1.PlaceholderColor3 = Color3.fromRGB(230.00000149011612, 230.00000149011612, 230.00000149011612)
u85._TextBox1.PlaceholderText = 'Enter animation ID                                                                            (only works for animation made by roblox)'
u85._TextBox1.Text = ''
u85._TextBox1.TextColor3 = Color3.fromRGB(255, 255, 255)
u85._TextBox1.TextScaled = true
u85._TextBox1.TextSize = 14
u85._TextBox1.TextWrapped = true
u85._TextBox1.AnchorPoint = Vector2.new(0, 1)
u85._TextBox1.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u85._TextBox1.BackgroundTransparency = 1
u85._TextBox1.BorderColor3 = Color3.fromRGB(0, 0, 0)
u85._TextBox1.BorderSizePixel = 0
u85._TextBox1.Position = UDim2.new(0, 0, 1, 0)
u85._TextBox1.Size = UDim2.new(1, 0, 0.150000006, 0)
u85._TextBox1.Parent = u85._CanvasGroup

u85._TextBox1.FocusLost:Connect(function(p86)
    if p86 and (_Model and _Humanoid) then
        local _Animation2 = Instance.new('Animation', workspace)

        _Animation2.AnimationId = 'rbxassetid://' .. u85._TextBox1.Text

        if u8 then
            u8:Stop()
        end

        u8 = _Humanoid:LoadAnimation(_Animation2)

        u8:Play()
        _Animation2:Destroy()

        u8.Looped = u7

        u8.Stopped:Wait()
    end
end)

u85._UIStroke1.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
u85._UIStroke1.Color = Color3.fromRGB(118.00000816583633, 147.00000643730164, 206.000018119812)
u85._UIStroke1.Thickness = 5
u85._UIStroke1.Parent = u85._TextBox1
u85._TextBox.Font = Enum.Font.SourceSansBold
u85._TextBox.PlaceholderColor3 = Color3.fromRGB(230.00000149011612, 230.00000149011612, 230.00000149011612)
u85._TextBox.PlaceholderText = ''
u85._TextBox.Text = 'discord.gg/aWefZrc7Bq'
u85._TextBox.TextColor3 = Color3.fromRGB(146.00000649690628, 181.0000044107437, 255)
u85._TextBox.TextScaled = true
u85._TextBox.TextSize = 14
u85._TextBox.TextWrapped = true
u85._TextBox.AnchorPoint = Vector2.new(0.5, 1)
u85._TextBox.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u85._TextBox.BackgroundTransparency = 1
u85._TextBox.BorderColor3 = Color3.fromRGB(0, 0, 0)
u85._TextBox.BorderSizePixel = 0
u85._TextBox.Position = UDim2.new(0.5, 0, 0.949999988, 0)
u85._TextBox.Size = UDim2.new(0, 0, 0.400000006, 0)
u85._TextBox.AutomaticSize = Enum.AutomaticSize.X
u85._TextBox.Parent = u85._Frame

u85._TextBox:GetPropertyChangedSignal('Text'):Connect(function()
    u85._TextBox.Text = 'discord.gg/aWefZrc7Bq'
end)

u85._TextButton3.Font = Enum.Font.SourceSansBold
u85._TextButton3.Text = 'TP'
u85._TextButton3.TextColor3 = Color3.fromRGB(255, 255, 255)
u85._TextButton3.TextScaled = true
u85._TextButton3.TextSize = 14
u85._TextButton3.TextWrapped = true
u85._TextButton3.AnchorPoint = Vector2.new(1, 0.5)
u85._TextButton3.BackgroundColor3 = Color3.fromRGB(95, 230, 46)
u85._TextButton3.BorderColor3 = Color3.fromRGB(0, 0, 0)
u85._TextButton3.BorderSizePixel = 0
u85._TextButton3.Position = UDim2.new(0.879999995, 0, 0.5, 0)
u85._TextButton3.Size = UDim2.new(0.100000001, 0, 0.699999988, 0)
u85._TextButton3.ZIndex = 2
u85._TextButton3.Parent = u85._Frame

u85._TextButton3.MouseButton1Click:Connect(function()
    u52 = not u52
    u85._TextButton3.BackgroundColor3 = u52 and Color3.fromRGB(95, 230, 46) or Color3.fromRGB(255, 85, 88)
end)

u85._UICorner4.CornerRadius = UDim.new(0.300000012, 0)
u85._UICorner4.Parent = u85._TextButton3
u85._UIDragDetector.Parent = u85._CanvasGroup
u85._UIStroke2.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
u85._UIStroke2.Color = Color3.fromRGB(118.00000816583633, 147.00000643730164, 206.000018119812)
u85._UIStroke2.Thickness = 5
u85._UIStroke2.Parent = u85._CanvasGroup
u85._ScrollingFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
u85._ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
u85._ScrollingFrame.ScrollBarImageColor3 = Color3.fromRGB(89.00000229477882, 114.00000840425491, 158.00000578165054)
u85._ScrollingFrame.ScrollBarThickness = 8
u85._ScrollingFrame.Active = true
u85._ScrollingFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u85._ScrollingFrame.BackgroundTransparency = 1
u85._ScrollingFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
u85._ScrollingFrame.BorderSizePixel = 0
u85._ScrollingFrame.Position = UDim2.new(0, 0, 0.150000006, 0)
u85._ScrollingFrame.Size = UDim2.new(1, 0, 0.699999988, 0)
u85._ScrollingFrame.Parent = u85._CanvasGroup
u85._ScrollingFrame.ZIndex = 0
u85._UIListLayout.Padding = UDim.new(0, 0)
u85._UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
u85._UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
u85._UIListLayout.Parent = u85._ScrollingFrame
u85._TextButton1.Font = Enum.Font.SourceSansBold
u85._TextButton1.Text = 'Text'
u85._TextButton1.TextColor3 = Color3.fromRGB(146.00000649690628, 181.0000044107437, 255)
u85._TextButton1.TextScaled = true
u85._TextButton1.TextSize = 14
u85._TextButton1.TextWrapped = true
u85._TextButton1.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u85._TextButton1.BorderColor3 = Color3.fromRGB(0, 0, 0)
u85._TextButton1.BorderSizePixel = 0
u85._TextButton1.Size = UDim2.new(1, 0, 0.200000003, 0)
u85._TextButton1.Parent = u85._ScrollingFrame
u85._TextButton1.Visible = false
u85._UICorner1.CornerRadius = UDim.new(0.200000003, 0)
u85._UICorner1.Parent = u85._TextButton1
u85._UIStroke3.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
u85._UIStroke3.Color = Color3.fromRGB(127.00000762939453, 158.00000578165054, 221.00001722574234)
u85._UIStroke3.Thickness = 4
u85._UIStroke3.Parent = u85._TextButton1

_LocalPlayer.CharacterRemoving:Connect(function()
    if u85._ScreenGui then
        u85._ScreenGui:Destroy()
    end
    if _Model then
        _Model:Destroy()

        _Model = nil
    end
end)
u85._TextButton2.MouseButton1Click:Connect(function()
    u7 = not u7
    u85._TextButton2.BackgroundColor3 = u7 and Color3.fromRGB(95, 230, 46) or Color3.fromRGB(255, 85, 88)

    if u8 then
        u8.Looped = u7

        if u7 then
            if u7 then
                u8:Play()
            end
        else
            u8:Stop()
        end
    end
end)

local function v91(p88, p89)
    local v90 = u85._TextButton1:Clone()

    v90.Parent = u85._ScrollingFrame
    v90.Visible = true
    v90.Text = p88

    v90.MouseButton1Click:Connect(function()
        if _Model and _Humanoid then
            u54 = true

            u57(p89).Stopped:Wait()

            u54 = false
        end
    end)
end

v91('Idle 1', 'http://www.roblox.com/asset/?id=180435571')
v91('Idle 2', 'http://www.roblox.com/asset/?id=180435792')
v91('Walk', 'http://www.roblox.com/asset/?id=180426354')
v91('Jump', 'http://www.roblox.com/asset/?id=125750702')
v91('Fall', 'http://www.roblox.com/asset/?id=180436148')
v91('Climb', 'http://www.roblox.com/asset/?id=180436334')
v91('Sit', 'http://www.roblox.com/asset/?id=178130996')
v91('Tool None', 'http://www.roblox.com/asset/?id=182393478')
v91('Tool Slash', 'http://www.roblox.com/asset/?id=129967390')
v91('Tool Lunge', 'http://www.roblox.com/asset/?id=129967478')
v91('Wave', 'http://www.roblox.com/asset/?id=128777973')
v91('Point', 'http://www.roblox.com/asset/?id=128853357')
v91('Dance 1', 'http://www.roblox.com/asset/?id=182435998')
v91('Dance 2', 'http://www.roblox.com/asset/?id=182436842')
v91('Dance 3', 'http://www.roblox.com/asset/?id=182436935')
v91('Dance 4', 'http://www.roblox.com/asset/?id=27789359')
v91('Dance 5', 'http://www.roblox.com/asset/?id=30196114')
v91('Dance 6', 'http://www.roblox.com/asset/?id=248263260')
v91('Dance 7', 'http://www.roblox.com/asset/?id=45834924')
v91('Dance 8', 'http://www.roblox.com/asset/?id=33796059')
v91('Dance 9', 'http://www.roblox.com/asset/?id=28488254')
v91('Dance 10', 'http://www.roblox.com/asset/?id=52155728')
v91('Laugh', 'http://www.roblox.com/asset/?id=129423131')
v91('Cheer', 'http://www.roblox.com/asset/?id=129423030')
v91('Sword Walk', 'http://www.roblox.com/asset/?id=27745526')
