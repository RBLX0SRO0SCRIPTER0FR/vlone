
local _ScreenGui = Instance.new('ScreenGui')

_ScreenGui.Name = 'FESeraphicGUI'
_ScreenGui.Parent = game.CoreGui

local _Frame = Instance.new('Frame')

_Frame.Size = UDim2.new(0, 220, 0, 160)
_Frame.Position = UDim2.new(0.5, -110, 0.5, -80)
_Frame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
_Frame.BorderSizePixel = 0
_Frame.Active = true
_Frame.Draggable = true
_Frame.Parent = _ScreenGui

local _UIStroke = Instance.new('UIStroke')

_UIStroke.Thickness = 1
_UIStroke.Color = Color3.fromRGB(0, 0, 0)
_UIStroke.Parent = _Frame

local _UICorner = Instance.new('UICorner')

_UICorner.CornerRadius = UDim.new(0, 10)
_UICorner.Parent = _Frame

local _UIGradient = Instance.new('UIGradient')

_UIGradient.Rotation = 90
_UIGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(20, 20, 20)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 0, 0)),
})
_UIGradient.Transparency = NumberSequence.new(0, 1)
_UIGradient.Parent = _Frame

local _TextLabel = Instance.new('TextLabel')

_TextLabel.Size = UDim2.new(1, 0, 0, 30)
_TextLabel.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
_TextLabel.BorderSizePixel = 0
_TextLabel.Text = 'FE Seraphic Blade'
_TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel.Font = Enum.Font.GothamBold
_TextLabel.TextScaled = true
_TextLabel.Parent = _Frame

local _UICorner2 = Instance.new('UICorner')

_UICorner2.CornerRadius = UDim.new(0, 8)
_UICorner2.Parent = _TextLabel

local _UIStroke2 = Instance.new('UIStroke')

_UIStroke2.Thickness = 1
_UIStroke2.Color = Color3.fromRGB(0, 0, 0)
_UIStroke2.Parent = _TextLabel

local _TextButton = Instance.new('TextButton')

_TextButton.Size = UDim2.new(0.8, 0, 0.2, 0)
_TextButton.Position = UDim2.new(0.1, 0, 0.25, 0)
_TextButton.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
_TextButton.BorderSizePixel = 0
_TextButton.Text = 'Unleash Seraphic Blade'
_TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton.Font = Enum.Font.GothamBold
_TextButton.TextScaled = true
_TextButton.Parent = _Frame

local _UICorner3 = Instance.new('UICorner')

_UICorner3.CornerRadius = UDim.new(0, 8)
_UICorner3.Parent = _TextButton

local _UIStroke3 = Instance.new('UIStroke')

_UIStroke3.Thickness = 1
_UIStroke3.Color = Color3.fromRGB(0, 0, 0)
_UIStroke3.Parent = _TextButton

local _TextButton2 = Instance.new('TextButton')

_TextButton2.Size = UDim2.new(0.8, 0, 0.2, 0)
_TextButton2.Position = UDim2.new(0.1, 0, 0.5, 0)
_TextButton2.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
_TextButton2.BorderSizePixel = 0
_TextButton2.Text = 'Stop Anim'
_TextButton2.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton2.Font = Enum.Font.GothamBold
_TextButton2.TextScaled = true
_TextButton2.Parent = _Frame

local _UICorner4 = Instance.new('UICorner')

_UICorner4.CornerRadius = UDim.new(0, 8)
_UICorner4.Parent = _TextButton2

local _UIStroke4 = Instance.new('UIStroke')

_UIStroke4.Thickness = 1
_UIStroke4.Color = Color3.fromRGB(0, 0, 0)
_UIStroke4.Parent = _TextButton2

local _TextButton3 = Instance.new('TextButton')

_TextButton3.Size = UDim2.new(0.8, 0, 0.2, 0)
_TextButton3.Position = UDim2.new(0.1, 0, 0.75, 0)
_TextButton3.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
_TextButton3.BorderSizePixel = 0
_TextButton3.Text = 'Touch Fling'
_TextButton3.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton3.Font = Enum.Font.GothamBold
_TextButton3.TextScaled = true
_TextButton3.Parent = _Frame

local _UICorner5 = Instance.new('UICorner')

_UICorner5.CornerRadius = UDim.new(0, 8)
_UICorner5.Parent = _TextButton3

local _UIStroke5 = Instance.new('UIStroke')

_UIStroke5.Thickness = 1
_UIStroke5.Color = Color3.fromRGB(0, 0, 0)
_UIStroke5.Parent = _TextButton3

local u18 = '\n    loadstring(game:HttpGet("https://pastefy.app/MVr2V8BO/raw"))()\nloadstring(game:HttpGet("https://pastefy.app/JF0OD2v2/raw"))()\nloadstring(game:HttpGet("https://pastefy.app/xrs9wkP3/raw"))()\nloadstring(game:HttpGet("https://pastefy.app/NxlZ5KGi/raw"))()\n'

_TextButton.MouseButton1Click:Connect(function()
    loadstring(u18)()
end)
_TextButton2.MouseButton1Click:Connect(function()
    local v19, v20, v21 = ipairs({
        'Punch',
        'Defense',
    })

    while true do
        local v22

        v21, v22 = v19(v20, v21)

        if v21 == nil then
            break
        end

        local v23 = game.Players.LocalPlayer.Backpack:FindFirstChild(v22)

        if v23 then
            v23:Destroy()
        end

        local v24 = game.Players.LocalPlayer.Character:FindFirstChild(v22)

        if v24 then
            v24:Destroy()
        end
    end

    local _Character = game.Players.LocalPlayer.Character

    if _Character then
        local _Humanoid = _Character:FindFirstChild('Humanoid')

        if _Humanoid then
            local _Animator = _Humanoid:FindFirstChild('Animator')

            if _Animator then
                local v28, v29, v30 = ipairs(_Animator:GetPlayingAnimationTracks())

                while true do
                    local v31

                    v30, v31 = v28(v29, v30)

                    if v30 == nil then
                        break
                    end

                    v31.Looped = false

                    v31:Stop(0)
                end
            end
        end

        local v32 = getconnections(game:GetService('RunService').Stepped)
        local v33, v34, v35 = ipairs(v32)

        while true do
            local v36

            v35, v36 = v33(v34, v35)

            if v35 == nil then
                break
            end

            v36:Disable()
        end

        local v37, v38, v39 = ipairs(_Character:GetDescendants())

        while true do
            local v40

            v39, v40 = v37(v38, v39)

            if v39 == nil then
                break
            end
            if v40:IsA('Highlight') or (v40:IsA('Part') or v40:IsA('Sound')) then
                v40:Destroy()
            end
        end
    end
end)
_TextButton3.MouseButton1Click:Connect(function()
    loadstring(game:HttpGet('https://pastebin.com/raw/LgZwZ7ZB'))()
end)
game.StarterGui:SetCore('SendNotification', {
    Title = 'YT: G10',
    Text = 'Stop Anim makes you reset!',
    Duration = 7,
    Button1 = 'Alright',
})
