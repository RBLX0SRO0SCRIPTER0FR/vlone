
local _ScreenGui = Instance.new('ScreenGui')

_ScreenGui.Name = 'FESCP096GUI'
_ScreenGui.Parent = game.CoreGui

local _Frame = Instance.new('Frame')

_Frame.Size = UDim2.new(0, 200, 0, 120)
_Frame.Position = UDim2.new(0.5, -100, 0.5, -60)
_Frame.BackgroundColor3 = Color3.fromRGB(200, 200, 200)
_Frame.BorderSizePixel = 2
_Frame.Active = true
_Frame.Draggable = true
_Frame.Parent = _ScreenGui

local _TextLabel = Instance.new('TextLabel')

_TextLabel.Size = UDim2.new(1, 0, 0, 25)
_TextLabel.BackgroundColor3 = Color3.fromRGB(180, 180, 180)
_TextLabel.BorderSizePixel = 2
_TextLabel.Text = 'FE SCP-096'
_TextLabel.TextColor3 = Color3.fromRGB(0, 0, 0)
_TextLabel.Font = Enum.Font.GothamBold
_TextLabel.TextScaled = true
_TextLabel.Parent = _Frame

local _TextButton = Instance.new('TextButton')

_TextButton.Size = UDim2.new(0.8, 0, 0.25, 0)
_TextButton.Position = UDim2.new(0.1, 0, 0.35, 0)
_TextButton.BackgroundColor3 = Color3.fromRGB(220, 220, 220)
_TextButton.BorderSizePixel = 2
_TextButton.Text = 'Run FE SCP-096'
_TextButton.TextColor3 = Color3.fromRGB(0, 0, 0)
_TextButton.Font = Enum.Font.GothamBold
_TextButton.TextScaled = true
_TextButton.Parent = _Frame

local _TextButton2 = Instance.new('TextButton')

_TextButton2.Size = UDim2.new(0.8, 0, 0.25, 0)
_TextButton2.Position = UDim2.new(0.1, 0, 0.65, 0)
_TextButton2.BackgroundColor3 = Color3.fromRGB(220, 220, 220)
_TextButton2.BorderSizePixel = 2
_TextButton2.Text = 'Stop Anim'
_TextButton2.TextColor3 = Color3.fromRGB(0, 0, 0)
_TextButton2.Font = Enum.Font.GothamBold
_TextButton2.TextScaled = true
_TextButton2.Parent = _Frame

_TextButton.MouseButton1Click:Connect(function()
    loadstring(game:HttpGet('https://pastefy.app/FSXAhDgV/raw'))()
    print('Run FE SCP-096 functionality executed.')
end)
_TextButton2.MouseButton1Click:Connect(function()
    local v6, v7, v8 = ipairs({
        'Punch',
        'Defense',
    })

    while true do
        local v9

        v8, v9 = v6(v7, v8)

        if v8 == nil then
            break
        end

        local v10 = game.Players.LocalPlayer.Backpack:FindFirstChild(v9)

        if v10 then
            v10:Destroy()
        end

        local v11 = game.Players.LocalPlayer.Character:FindFirstChild(v9)

        if v11 then
            v11:Destroy()
        end
    end

    local _Character = game.Players.LocalPlayer.Character

    if _Character then
        local _Humanoid = _Character:FindFirstChild('Humanoid')

        if _Humanoid then
            local _Animator = _Humanoid:FindFirstChild('Animator')

            if _Animator then
                local v15, v16, v17 = ipairs(_Animator:GetPlayingAnimationTracks())

                while true do
                    local v18

                    v17, v18 = v15(v16, v17)

                    if v17 == nil then
                        break
                    end

                    v18.Looped = false

                    v18:Stop(0)
                end
            end
        end

        local v19 = getconnections(game:GetService('RunService').Stepped)
        local v20, v21, v22 = ipairs(v19)

        while true do
            local v23

            v22, v23 = v20(v21, v22)

            if v22 == nil then
                break
            end

            v23:Disable()
        end

        local v24, v25, v26 = ipairs(_Character:GetDescendants())

        while true do
            local v27

            v26, v27 = v24(v25, v26)

            if v26 == nil then
                break
            end
            if v27:IsA('Highlight') or (v27:IsA('Part') or v27:IsA('Sound')) then
                v27:Destroy()
            end
        end
    end
end)
game.StarterGui:SetCore('SendNotification', {
    Title = 'YT: G10',
    Text = 'Stop Anim makes you reset!',
    Duration = 7,
    Button1 = 'Alright',
})
