
local _LocalPlayer = game.Players.LocalPlayer
local u2 = _LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()
local v3 = u2
local _Animator = u2.WaitForChild(v3, 'Humanoid'):WaitForChild('Animator')
local v5 = u2
local u6 = u2.WaitForChild(v5, 'HumanoidRootPart')
local u7 = {
    ScreenGui_1 = Instance.new('ScreenGui', game:GetService('Players').LocalPlayer:WaitForChild('PlayerGui')),
}

u7.ScreenGui_1.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
u7.Ability4_2 = Instance.new('TextButton', u7.ScreenGui_1)
u7.Ability4_2.TextWrapped = true
u7.Ability4_2.BorderSizePixel = 0
u7.Ability4_2.TextScaled = true
u7.Ability4_2.TextColor3 = Color3.fromRGB(255, 255, 255)
u7.Ability4_2.BackgroundColor3 = Color3.fromRGB(100, 100, 100)
u7.Ability4_2.FontFace = Font.new('rbxasset://fonts/families/Arial.json', Enum.FontWeight.Bold, Enum.FontStyle.Normal)
u7.Ability4_2.AnchorPoint = Vector2.new(0.5, 0.5)
u7.Ability4_2.Size = UDim2.new(0.09, 0, 0.2, 0)
u7.Ability4_2.Text = '4'
u7.Ability4_2.Name = 'Ability4'
u7.Ability4_2.Position = UDim2.new(0.925, 0, 0.35, 0)
u7.UIStroke2_3 = Instance.new('UIStroke', u7.Ability4_2)
u7.UIStroke2_3.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
u7.UIStroke2_3.Name = 'UIStroke2'
u7.UIStroke2_3.Thickness = 2.5
u7.UIStroke2_3.Color = Color3.fromRGB(153, 153, 153)
u7.UIGradient_4 = Instance.new('UIGradient', u7.UIStroke2_3)
u7.UIGradient_4.Rotation = 270
u7.UIGradient_4.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(110, 110, 110)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255)),
})
u7.UICorner_5 = Instance.new('UICorner', u7.Ability4_2)
u7.UIGradient_6 = Instance.new('UIGradient', u7.Ability4_2)
u7.UIGradient_6.Rotation = 270
u7.UIGradient_6.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(110, 110, 110)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255)),
})
u7.UIStroke_7 = Instance.new('UIStroke', u7.Ability4_2)
u7.UIAspectRatioConstraint_8 = Instance.new('UIAspectRatioConstraint', u7.Ability4_2)
u7.UIAspectRatioConstraint_8.AspectRatio = 1.10085
u7.Ability1_9 = Instance.new('TextButton', u7.ScreenGui_1)
u7.Ability1_9.TextWrapped = true
u7.Ability1_9.BorderSizePixel = 0
u7.Ability1_9.TextScaled = true
u7.Ability1_9.TextColor3 = Color3.fromRGB(255, 255, 255)
u7.Ability1_9.BackgroundColor3 = Color3.fromRGB(100, 100, 100)
u7.Ability1_9.FontFace = Font.new('rbxasset://fonts/families/Arial.json', Enum.FontWeight.Bold, Enum.FontStyle.Normal)
u7.Ability1_9.AnchorPoint = Vector2.new(0.5, 0.5)
u7.Ability1_9.Size = UDim2.new(0.09, 0, 0.2, 0)
u7.Ability1_9.Text = '1'
u7.Ability1_9.Name = 'Ability1'
u7.Ability1_9.Position = UDim2.new(0.8, 0, 0.85, 0)
u7.UIStroke2_a = Instance.new('UIStroke', u7.Ability1_9)
u7.UIStroke2_a.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
u7.UIStroke2_a.Name = 'UIStroke2'
u7.UIStroke2_a.Thickness = 2.5
u7.UIStroke2_a.Color = Color3.fromRGB(153, 153, 153)
u7.UIGradient_b = Instance.new('UIGradient', u7.UIStroke2_a)
u7.UIGradient_b.Rotation = 270
u7.UIGradient_b.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(110, 110, 110)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255)),
})
u7.UICorner_c = Instance.new('UICorner', u7.Ability1_9)
u7.UIGradient_d = Instance.new('UIGradient', u7.Ability1_9)
u7.UIGradient_d.Rotation = 270
u7.UIGradient_d.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(110, 110, 110)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255)),
})
u7.UIStroke_e = Instance.new('UIStroke', u7.Ability1_9)
u7.UIAspectRatioConstraint_f = Instance.new('UIAspectRatioConstraint', u7.Ability1_9)
u7.UIAspectRatioConstraint_f.AspectRatio = 1.10085
u7.Ability2_10 = Instance.new('TextButton', u7.ScreenGui_1)
u7.Ability2_10.TextWrapped = true
u7.Ability2_10.BorderSizePixel = 0
u7.Ability2_10.TextScaled = true
u7.Ability2_10.TextColor3 = Color3.fromRGB(255, 255, 255)
u7.Ability2_10.BackgroundColor3 = Color3.fromRGB(100, 100, 100)
u7.Ability2_10.FontFace = Font.new('rbxasset://fonts/families/Arial.json', Enum.FontWeight.Bold, Enum.FontStyle.Normal)
u7.Ability2_10.AnchorPoint = Vector2.new(0.5, 0.5)
u7.Ability2_10.Size = UDim2.new(0.09, 0, 0.2, 0)
u7.Ability2_10.Text = '2'
u7.Ability2_10.Name = 'Ability2'
u7.Ability2_10.Position = UDim2.new(0.8, 0, 0.6, 0)
u7.UIStroke2_11 = Instance.new('UIStroke', u7.Ability2_10)
u7.UIStroke2_11.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
u7.UIStroke2_11.Name = 'UIStroke2'
u7.UIStroke2_11.Thickness = 2.5
u7.UIStroke2_11.Color = Color3.fromRGB(153, 153, 153)
u7.UIGradient_12 = Instance.new('UIGradient', u7.UIStroke2_11)
u7.UIGradient_12.Rotation = 270
u7.UIGradient_12.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(110, 110, 110)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255)),
})
u7.UICorner_13 = Instance.new('UICorner', u7.Ability2_10)
u7.UIGradient_14 = Instance.new('UIGradient', u7.Ability2_10)
u7.UIGradient_14.Rotation = 270
u7.UIGradient_14.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(110, 110, 110)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255)),
})
u7.UIStroke_15 = Instance.new('UIStroke', u7.Ability2_10)
u7.UIAspectRatioConstraint_16 = Instance.new('UIAspectRatioConstraint', u7.Ability2_10)
u7.UIAspectRatioConstraint_16.AspectRatio = 1.10085
u7.Ability3_17 = Instance.new('TextButton', u7.ScreenGui_1)
u7.Ability3_17.TextWrapped = true
u7.Ability3_17.BorderSizePixel = 0
u7.Ability3_17.TextScaled = true
u7.Ability3_17.TextColor3 = Color3.fromRGB(255, 255, 255)
u7.Ability3_17.BackgroundColor3 = Color3.fromRGB(100, 100, 100)
u7.Ability3_17.FontFace = Font.new('rbxasset://fonts/families/Arial.json', Enum.FontWeight.Bold, Enum.FontStyle.Normal)
u7.Ability3_17.AnchorPoint = Vector2.new(0.5, 0.5)
u7.Ability3_17.Size = UDim2.new(0.09, 0, 0.2, 0)
u7.Ability3_17.Text = '3'
u7.Ability3_17.Name = 'Ability3'
u7.Ability3_17.Position = UDim2.new(0.925, 0, 0.6, 0)
u7.UIStroke2_18 = Instance.new('UIStroke', u7.Ability3_17)
u7.UIStroke2_18.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
u7.UIStroke2_18.Name = 'UIStroke2'
u7.UIStroke2_18.Thickness = 2.5
u7.UIStroke2_18.Color = Color3.fromRGB(153, 153, 153)
u7.UIGradient_19 = Instance.new('UIGradient', u7.UIStroke2_18)
u7.UIGradient_19.Rotation = 270
u7.UIGradient_19.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(110, 110, 110)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255)),
})
u7.UICorner_1a = Instance.new('UICorner', u7.Ability3_17)
u7.UIGradient_1b = Instance.new('UIGradient', u7.Ability3_17)
u7.UIGradient_1b.Rotation = 270
u7.UIGradient_1b.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(110, 110, 110)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255)),
})
u7.UIStroke_1c = Instance.new('UIStroke', u7.Ability3_17)
u7.UIAspectRatioConstraint_1d = Instance.new('UIAspectRatioConstraint', u7.Ability3_17)
u7.UIAspectRatioConstraint_1d.AspectRatio = 1.10085
u7.TPFrame_2 = Instance.new('Frame', u7.ScreenGui_1)
u7.TPFrame_2.BorderSizePixel = 0
u7.TPFrame_2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u7.TPFrame_2.AnchorPoint = Vector2.new(0.5, 0.5)
u7.TPFrame_2.Style = Enum.FrameStyle.RobloxSquare
u7.TPFrame_2.ClipsDescendants = true
u7.TPFrame_2.Size = UDim2.new(0.4, 0, 0.6, 0)
u7.TPFrame_2.Position = UDim2.new(0.5, 0, 0.5, 0)
u7.TPFrame_2.Name = 'TPFrame'
u7.TPFrame_2.Visible = false
u7.Tp5Button_3 = Instance.new('TextButton', u7.TPFrame_2)
u7.Tp5Button_3.TextWrapped = true
u7.Tp5Button_3.BorderSizePixel = 0
u7.Tp5Button_3.TextScaled = true
u7.Tp5Button_3.TextColor3 = Color3.fromRGB(255, 255, 255)
u7.Tp5Button_3.BackgroundColor3 = Color3.fromRGB(99, 99, 99)
u7.Tp5Button_3.AnchorPoint = Vector2.new(0.5, 0.5)
u7.Tp5Button_3.Size = UDim2.new(0.19033, 0, 0.27635, 0)
u7.Tp5Button_3.Text = 'Apol Islend \u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}'
u7.Tp5Button_3.Name = 'Tp5Button'
u7.Tp5Button_3.Position = UDim2.new(0.5, 0, 0.8, 0)
u7.UICorner_4 = Instance.new('UICorner', u7.Tp5Button_3)
u7.UIGradient_5 = Instance.new('UIGradient', u7.Tp5Button_3)
u7.UIGradient_5.Rotation = 270
u7.UIGradient_5.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(6, 6, 6)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255)),
})
u7.UIStroke_6 = Instance.new('UIStroke', u7.Tp5Button_3)
u7.Tp3Button_7 = Instance.new('TextButton', u7.TPFrame_2)
u7.Tp3Button_7.TextWrapped = true
u7.Tp3Button_7.BorderSizePixel = 0
u7.Tp3Button_7.TextScaled = true
u7.Tp3Button_7.TextColor3 = Color3.fromRGB(255, 255, 255)
u7.Tp3Button_7.BackgroundColor3 = Color3.fromRGB(99, 99, 99)
u7.Tp3Button_7.AnchorPoint = Vector2.new(0.5, 0.5)
u7.Tp3Button_7.Size = UDim2.new(0.19033, 0, 0.27635, 0)
u7.Tp3Button_7.Text = 'Canon \u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}'
u7.Tp3Button_7.Name = 'Tp3Button'
u7.Tp3Button_7.Position = UDim2.new(0.75, 0, 0.45, 0)
u7.UICorner_8 = Instance.new('UICorner', u7.Tp3Button_7)
u7.UIGradient_9 = Instance.new('UIGradient', u7.Tp3Button_7)
u7.UIGradient_9.Rotation = 270
u7.UIGradient_9.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(6, 6, 6)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255)),
})
u7.UIStroke_a = Instance.new('UIStroke', u7.Tp3Button_7)
u7.Tp4Button_b = Instance.new('TextButton', u7.TPFrame_2)
u7.Tp4Button_b.TextWrapped = true
u7.Tp4Button_b.BorderSizePixel = 0
u7.Tp4Button_b.TextScaled = true
u7.Tp4Button_b.TextColor3 = Color3.fromRGB(255, 255, 255)
u7.Tp4Button_b.BackgroundColor3 = Color3.fromRGB(99, 99, 99)
u7.Tp4Button_b.AnchorPoint = Vector2.new(0.5, 0.5)
u7.Tp4Button_b.Size = UDim2.new(0.19033, 0, 0.27635, 0)
u7.Tp4Button_b.Text = 'Loby \u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}'
u7.Tp4Button_b.Name = 'Tp4Button'
u7.Tp4Button_b.Position = UDim2.new(0.25, 0, 0.8, 0)
u7.UICorner_c = Instance.new('UICorner', u7.Tp4Button_b)
u7.UIGradient_d = Instance.new('UIGradient', u7.Tp4Button_b)
u7.UIGradient_d.Rotation = 270
u7.UIGradient_d.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(6, 6, 6)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255)),
})
u7.UIStroke_e = Instance.new('UIStroke', u7.Tp4Button_b)
u7.IThinkTextIsSupposedToBeHere_f = Instance.new('TextLabel', u7.TPFrame_2)
u7.IThinkTextIsSupposedToBeHere_f.TextWrapped = true
u7.IThinkTextIsSupposedToBeHere_f.BorderSizePixel = 0
u7.IThinkTextIsSupposedToBeHere_f.TextScaled = true
u7.IThinkTextIsSupposedToBeHere_f.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
u7.IThinkTextIsSupposedToBeHere_f.FontFace = Font.new('rbxasset://fonts/families/Nunito.json', Enum.FontWeight.Regular, Enum.FontStyle.Normal)
u7.IThinkTextIsSupposedToBeHere_f.TextColor3 = Color3.fromRGB(255, 255, 255)
u7.IThinkTextIsSupposedToBeHere_f.BackgroundTransparency = 1
u7.IThinkTextIsSupposedToBeHere_f.AnchorPoint = Vector2.new(0.5, 0.5)
u7.IThinkTextIsSupposedToBeHere_f.Size = UDim2.new(0.95167, 0, 0.27635, 0)
u7.IThinkTextIsSupposedToBeHere_f.Text = 'Ghoul To?1?1?1 \u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}'
u7.IThinkTextIsSupposedToBeHere_f.Name = 'IThinkTextIsSupposedToBeHere'
u7.IThinkTextIsSupposedToBeHere_f.Position = UDim2.new(0.5, 0, 0.1, 0)
u7.UIGradient_10 = Instance.new('UIGradient', u7.IThinkTextIsSupposedToBeHere_f)
u7.UIGradient_10.Rotation = 270
u7.UIGradient_10.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(6, 6, 6)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255)),
})
u7.Tp2Button_11 = Instance.new('TextButton', u7.TPFrame_2)
u7.Tp2Button_11.TextWrapped = true
u7.Tp2Button_11.BorderSizePixel = 0
u7.Tp2Button_11.TextScaled = true
u7.Tp2Button_11.TextColor3 = Color3.fromRGB(255, 255, 255)
u7.Tp2Button_11.BackgroundColor3 = Color3.fromRGB(99, 99, 99)
u7.Tp2Button_11.AnchorPoint = Vector2.new(0.5, 0.5)
u7.Tp2Button_11.Size = UDim2.new(0.19033, 0, 0.27635, 0)
u7.Tp2Button_11.Text = 'Defaulti Islend \u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}'
u7.Tp2Button_11.Name = 'Tp2Button'
u7.Tp2Button_11.Position = UDim2.new(0.5, 0, 0.45, 0)
u7.UICorner_12 = Instance.new('UICorner', u7.Tp2Button_11)
u7.UIGradient_13 = Instance.new('UIGradient', u7.Tp2Button_11)
u7.UIGradient_13.Rotation = 270
u7.UIGradient_13.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(6, 6, 6)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255)),
})
u7.UIStroke_14 = Instance.new('UIStroke', u7.Tp2Button_11)
u7.Tp1Button_15 = Instance.new('TextButton', u7.TPFrame_2)
u7.Tp1Button_15.TextWrapped = true
u7.Tp1Button_15.BorderSizePixel = 0
u7.Tp1Button_15.TextScaled = true
u7.Tp1Button_15.TextColor3 = Color3.fromRGB(255, 255, 255)
u7.Tp1Button_15.BackgroundColor3 = Color3.fromRGB(99, 99, 99)
u7.Tp1Button_15.AnchorPoint = Vector2.new(0.5, 0.5)
u7.Tp1Button_15.Size = UDim2.new(0.19033, 0, 0.27635, 0)
u7.Tp1Button_15.Text = 'Mein Islend \u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}'
u7.Tp1Button_15.Name = 'Tp1Button'
u7.Tp1Button_15.Position = UDim2.new(0.25, 0, 0.45, 0)
u7.UICorner_16 = Instance.new('UICorner', u7.Tp1Button_15)
u7.UIGradient_17 = Instance.new('UIGradient', u7.Tp1Button_15)
u7.UIGradient_17.Rotation = 270
u7.UIGradient_17.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(6, 6, 6)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255)),
})
u7.UIStroke_18 = Instance.new('UIStroke', u7.Tp1Button_15)
u7.UICorner_19 = Instance.new('UICorner', u7.TPFrame_2)
u7.UICorner_19.CornerRadius = UDim.new(0, 7)
u7.Tp6Button_1a = Instance.new('TextButton', u7.TPFrame_2)
u7.Tp6Button_1a.TextWrapped = true
u7.Tp6Button_1a.BorderSizePixel = 0
u7.Tp6Button_1a.TextScaled = true
u7.Tp6Button_1a.TextColor3 = Color3.fromRGB(255, 255, 255)
u7.Tp6Button_1a.BackgroundColor3 = Color3.fromRGB(99, 99, 99)
u7.Tp6Button_1a.AnchorPoint = Vector2.new(0.5, 0.5)
u7.Tp6Button_1a.Size = UDim2.new(0.19033, 0, 0.27635, 0)
u7.Tp6Button_1a.Text = '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}'
u7.Tp6Button_1a.Name = 'Tp6Button'
u7.Tp6Button_1a.Position = UDim2.new(0.75, 0, 0.8, 0)
u7.UICorner_1b = Instance.new('UICorner', u7.Tp6Button_1a)
u7.UIGradient_1c = Instance.new('UIGradient', u7.Tp6Button_1a)
u7.UIGradient_1c.Rotation = 270
u7.UIGradient_1c.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(6, 6, 6)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255)),
})
u7.UIStroke_1d = Instance.new('UIStroke', u7.Tp6Button_1a)
u7.UIDragDetector_1e = Instance.new('UIDragDetector', u7.TPFrame_2)
u7.UIAspectRatioConstraint_1f = Instance.new('UIAspectRatioConstraint', u7.TPFrame_2)
u7.UIAspectRatioConstraint_1f.AspectRatio = 1.63089

local _Tp1Button_15 = u7.Tp1Button_15
local _Tp2Button_11 = u7.Tp2Button_11
local _Tp3Button_7 = u7.Tp3Button_7
local _Tp4Button_b = u7.Tp4Button_b
local _Tp5Button_3 = u7.Tp5Button_3
local _Tp6Button_1a = u7.Tp6Button_1a
local u14 = false

_Tp1Button_15.MouseButton1Click:Connect(function()
    if not u14 then
        u14 = true

        game:GetService('ReplicatedStorage').Prop:FireServer()

        u6.CFrame = CFrame.new(-7.899069309234619, -5.167867183685303, -0.4511084258556366)

        task.wait(0.2)
        game:GetService('ReplicatedStorage'):WaitForChild('RetroAbility'):FireServer(unpack({
            'Ban Hammer',
        }))
        task.wait(9)

        u14 = true
    end
end)
_Tp2Button_11.MouseButton1Click:Connect(function()
    if not u14 then
        u14 = true

        game:GetService('ReplicatedStorage').Prop:FireServer()

        u6.CFrame = CFrame.new(123.69573211669922, 359.98406982421875, -1.8780510425567627)

        task.wait(0.2)
        game:GetService('ReplicatedStorage'):WaitForChild('RetroAbility'):FireServer(unpack({
            'Ban Hammer',
        }))
        task.wait(9)

        u14 = true
    end
end)
_Tp3Button_7.MouseButton1Click:Connect(function()
    if not u14 then
        u14 = true

        game:GetService('ReplicatedStorage').Prop:FireServer()

        u6.CFrame = CFrame.new(264.19970703125, 33.684593200683594, 192.2638702392578)

        task.wait(0.2)
        game:GetService('ReplicatedStorage'):WaitForChild('RetroAbility'):FireServer(unpack({
            'Ban Hammer',
        }))
        task.wait(9)

        u14 = true
    end
end)
_Tp4Button_b.MouseButton1Click:Connect(function()
    if not u14 then
        u14 = true

        game:GetService('ReplicatedStorage').Prop:FireServer()

        u6.CFrame = CFrame.new(-1087.1669921875, 326.69830322265625, -1.7698017358779907)

        task.wait(0.2)
        game:GetService('ReplicatedStorage'):WaitForChild('RetroAbility'):FireServer(unpack({
            'Ban Hammer',
        }))
        task.wait(9)

        u14 = true
    end
end)
_Tp5Button_3.MouseButton1Click:Connect(function()
    if not u14 then
        u14 = true

        game:GetService('ReplicatedStorage').Prop:FireServer()

        u6.CFrame = CFrame.new(-397.0212707519531, 50.764286041259766, -15.579940795898438)

        task.wait(0.2)
        game:GetService('ReplicatedStorage'):WaitForChild('RetroAbility'):FireServer(unpack({
            'Ban Hammer',
        }))
        task.wait(9)

        u14 = true
    end
end)
_Tp6Button_1a.MouseButton1Click:Connect(function()
    if not u14 then
        u14 = true

        game:GetService('ReplicatedStorage').Prop:FireServer()

        u6.CFrame = CFrame.new(222.84228515625, -15.716200828552246, 14.757220268249512)

        task.wait(0.2)
        game:GetService('ReplicatedStorage'):WaitForChild('RetroAbility'):FireServer(unpack({
            'Ban Hammer',
        }))
        task.wait(9)

        u14 = true
    end
end)
game:GetService('TweenService')

local _Ability1_9 = u7.Ability1_9
local _Ability2_10 = u7.Ability2_10
local _Ability3_17 = u7.Ability3_17
local _Ability4_2 = u7.Ability4_2
local u19 = false
local u20 = false
local u21 = false

_Ability1_9.MouseButton1Click:Connect(function()
    if not u19 then
        u19 = true

        local _Part = Instance.new('Part', nil)

        _Part.Name = 'H'
        _Part.Size = Vector3.new(8, 3, 8)
        _Part.Massless = true
        _Part.Color = Color3.new(1, 0, 0)
        _Part.Material = Enum.Material.ForceField
        _Part.CanCollide = false
        _Part.CFrame = u6.CFrame

        local u23 = false

        _Part.Touched:Connect(function(p24)
            if not u23 then
                local _Parent = p24.Parent
                local v26 = _Parent ~= u2 and _Parent:FindFirstChild('Torso')

                if v26 then
                    game:GetService('ReplicatedStorage').GeneralHit:FireServer(unpack({v26}))

                    u23 = true

                    task.wait(0.35)

                    u23 = false
                end
            end
        end)

        local _Weld = Instance.new('Weld')

        _Weld.Part0 = _Part
        _Weld.Part1 = u6
        _Weld.Parent = u6
        _Weld.C0 = CFrame.new(0, 0, 3.75)

        local _Animation = Instance.new('Animation')

        _Animation.AnimationId = 'rbxassetid://91293014684381'

        _Animator:LoadAnimation(_Animation):Play()
        wait(0.35)

        _Part.Parent = u6

        game.Debris:AddItem(_Part, 0.35)
        game.Debris:AddItem(_Weld, 0.35)
        task.wait(1)

        u19 = false
    end
end)

local u29 = false
local u30 = false

_Ability2_10.MouseButton1Click:Connect(function()
    if not u20 then
        u20 = true

        local _Animation2 = Instance.new('Animation')

        _Animation2.AnimationId = 'rbxassetid://17570131222'

        local u32 = _Animator:LoadAnimation(_Animation2)

        local function v33()
            task.spawn(function()
                while u29 do
                    task.wait(0.003)

                    u6.CFrame = u6.CFrame * CFrame.new(0, 0, -2)
                    u32.TimePosition = 2
                end
            end)
        end

        local _Part2 = Instance.new('Part', nil)

        _Part2.Name = 'Hitbox'
        _Part2.Color = Color3.new(1, 0, 0)
        _Part2.Material = Enum.Material.ForceField
        _Part2.Massless = true
        _Part2.Size = Vector3.new(10, 10, 10)
        _Part2.CanCollide = false
        _Part2.CFrame = u6.CFrame

        local _Weld2 = Instance.new('Weld')

        _Weld2.Part0 = _Part2
        _Weld2.Part1 = u6
        _Weld2.Parent = u6

        _Part2.Touched:Connect(function(p36)
            local _, _ = pcall(function()
                local _Parent2 = p36.Parent
                local v38 = _Parent2 ~= u2 and _Parent2:FindFirstChild('Torso')

                if v38 then
                    if u30 then
                        return
                    end

                    game:GetService('ReplicatedStorage'):WaitForChild('GeneralAbility'):FireServer()

                    local v39 = {
                        v38,
                        u6.CFrame + Vector3.new(0, -9000000000, -45),
                    }

                    game:GetService('ReplicatedStorage').Events.Plate:FireServer(unpack(v39))
                    game:GetService('ReplicatedStorage').GeneralHit:FireServer(unpack({v38}))

                    u30 = true

                    task.wait(1)

                    u30 = false
                end
            end)
        end)

        local v40 = u32

        u32.Play(v40)

        local v41 = u32

        u32.AdjustSpeed(v41, 1.5)
        task.wait(0.95)

        _Part2.Parent = u6
        u29 = true

        v33()
        task.wait(4)

        u29 = false

        local v42 = u32

        u32.Stop(v42)
        _Part2:Destroy()
        task.wait(5)

        u20 = false
    end
end)
_Ability3_17.MouseButton1Click:Connect(function()
    if u21 then
        return
    else
        u21 = true

        local u43 = false

        if not u43 then
            local _Animation3 = Instance.new('Animation')

            _Animation3.AnimationId = 'rbxassetid://15636048652'

            local v45 = _Animator:LoadAnimation(_Animation3)

            v45:Play()
            v45:AdjustSpeed(0.6)
            wait(1)

            local _Part3 = Instance.new('Part', workspace)

            _Part3.Name = 'Nova'
            _Part3.Size = Vector3.new(15, 15, 15)
            _Part3.Color = Color3.new(math.random(0, 1), math.random(0, 1), math.random(0, 1))
            _Part3.Material = Enum.Material.Neon
            _Part3.Shape = Enum.PartType.Ball
            _Part3.CanCollide = false
            _Part3.Anchored = false

            task.spawn(function()
                while _Part3 do
                    task.wait(0.15)

                    _Part3.Color = Color3.new(math.random(0, 1), math.random(0, 1), math.random(0, 1))
                end
            end)

            _Part3.CFrame = u6.CFrame

            local _LinearVelocity = Instance.new('LinearVelocity')

            _LinearVelocity.VectorVelocity = u6.CFrame.LookVector * 99
            _LinearVelocity.MaxForce = math.huge

            local _Attachment = Instance.new('Attachment', _Part3)

            _LinearVelocity.Attachment0 = _Attachment
            _LinearVelocity.Parent = _Part3

            task.delay(3, function()
                if not u43 and (_Part3 and _Part3.Parent) then
                    _Part3:Destroy()
                end
            end)
            _Part3.Touched:Connect(function(p49)
                local _Parent3 = p49.Parent
                local u51 = _Parent3 ~= u2 and _Parent3:FindFirstChild('Torso')

                if u51 then
                    u43 = true
                    _Part3.Size = Vector3.new(40, 40, 40)
                    _Part3.Anchored = true
                    _Part3.Material = Enum.Material.ForceField

                    _LinearVelocity:Destroy()
                    _Attachment:Destroy()
                    task.spawn(function()
                        for _ = 1, 35 do
                            task.wait(0.1)
                            game:GetService('ReplicatedStorage'):WaitForChild('GeneralAbility'):FireServer()

                            local v52 = {
                                u51,
                                Vector3.new(math.random(-1, 1), -9000000000, math.random(-1, 1)),
                            }

                            game:GetService('ReplicatedStorage').Events.Plate:FireServer(unpack(v52))
                        end
                        for _ = 1, 85 do
                            task.wait(0.1)

                            local v53 = {
                                u51,
                                Vector3.new(math.random(-5, 0.1), -9000000000, math.random(-5, 0.1)),
                            }

                            game:GetService('ReplicatedStorage').Events.Plate:FireServer(unpack(v53))
                        end
                    end)
                    task.wait(1)
                    _Part3:Destroy()
                end
            end)
            task.wait(3)

            u21 = false
        end
    end
end)
_Ability4_2.MouseButton1Click:Once(function()
    game:GetService('StarterGui'):SetCore('SendNotification', {
        Title = 'Note',
        Text = 'All Abilitys Have Global 9 Sec Cooldown Ok?',
        Duration = 5,
    })
end)
_Ability4_2.MouseButton1Click:Connect(function()
    u7.TPFrame_2.Visible = not u7.TPFrame_2.Visible
end)

u6.CFrame = CFrame.new(-8.265812873840332, -5.1728668212890625, -7.125276565551758)

return u7.ScreenGui_1, require
