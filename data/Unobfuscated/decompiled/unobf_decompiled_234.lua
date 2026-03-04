
local _ScreenGui = Instance.new('ScreenGui')

_ScreenGui.IgnoreGuiInset = true
_ScreenGui.ResetOnSpawn = false
_ScreenGui.Parent = game.Players.LocalPlayer.PlayerGui

local _BlurEffect = Instance.new('BlurEffect')

_BlurEffect.Size = 0
_BlurEffect.Parent = game.Lighting

local _ImageLabel = Instance.new('ImageLabel')

_ImageLabel.Size = UDim2.new(0.5, 0, 0.5, 0)
_ImageLabel.Position = UDim2.new(0.25, 0, 0.25, 0)
_ImageLabel.BackgroundTransparency = 1
_ImageLabel.Image = 'rbxassetid://107016529451647'
_ImageLabel.ImageTransparency = 1
_ImageLabel.ScaleType = Enum.ScaleType.Fit
_ImageLabel.Parent = _ScreenGui

print('Attempting to load loadingscreen')

local v4 = TweenInfo.new(2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
local v5 = TweenInfo.new(2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)

game:GetService('TweenService'):Create(_BlurEffect, v4, {Size = 24}):Play()
game:GetService('TweenService'):Create(_ImageLabel, v4, {ImageTransparency = 0}):Play()
task.wait(5)

local v6 = game:GetService('TweenService'):Create(_BlurEffect, v5, {Size = 0})
local v7 = game:GetService('TweenService'):Create(_ImageLabel, v5, {ImageTransparency = 1})

v7:Play()
v6:Play()
v7.Completed:Connect(function()
    _ScreenGui:Destroy()
    _BlurEffect:Destroy()
end)
task.delay(5, function()
    if getgenv().etheral.hitbox_expander.Enabled then
        _G.HeadSize = getgenv().etheral.hitbox_expander.Size
        _G.Disabled = false

        game:GetService('RunService').RenderStepped:Connect(function()
            if not _G.Disabled then
                local v8, v9, v10 = pairs(game:GetService('Players'):GetPlayers())

                while true do
                    local v11

                    v10, v11 = v8(v9, v10)

                    if v10 == nil then
                        break
                    end
                    if v11.Name ~= game:GetService('Players').LocalPlayer.Name and v11.Character and v11.Character:FindFirstChild('HumanoidRootPart') then
                        local _HumanoidRootPart = v11.Character.HumanoidRootPart

                        pcall(function()
                            _HumanoidRootPart.Size = Vector3.new(_G.HeadSize, _G.HeadSize, _G.HeadSize)
                            _HumanoidRootPart.Transparency = getgenv().etheral.hitbox_expander.Transparency
                            _HumanoidRootPart.Color = getgenv().etheral.hitbox_expander.Color
                            _HumanoidRootPart.Material = Enum.Material.ForceField
                            _HumanoidRootPart.CanCollide = false
                        end)
                    end
                end
            end
        end)
    end
    if getgenv().etheral.Visuals.Self.Enabled then
        local u25 = {
            player = game.Players.LocalPlayer,
            applyForceFieldToModel = function(p13, p14)
                local v15, v16, v17 = pairs(p13:GetDescendants())

                while true do
                    local v18

                    v17, v18 = v15(v16, v17)

                    if v17 == nil then
                        break
                    end
                    if v18:IsA('BasePart') then
                        v18.Material = Enum.Material.ForceField
                        v18.Color = p14
                        v18.CanCollide = false
                    end
                end
            end,
            setupCharacter = function(p19)
                u25.applyForceFieldToModel(p19, getgenv().etheral.Visuals.Self.Color)
                p19.ChildAdded:Connect(function(p20)
                    if p20:IsA('Tool') then
                        u25.applyForceFieldToModel(p20, getgenv().etheral.Visuals.Self.Held_Color)
                    end
                end)

                local v21, v22, v23 = pairs(p19:GetChildren())

                while true do
                    local v24

                    v23, v24 = v21(v22, v23)

                    if v23 == nil then
                        break
                    end
                    if v24:IsA('Tool') then
                        u25.applyForceFieldToModel(v24, getgenv().etheral.Visuals.Self.Held_Color)
                    end
                end
            end,
        }

        u25.player.CharacterAdded:Connect(function(p26)
            u25.setupCharacter(p26)
        end)

        if u25.player.Character then
            u25.setupCharacter(u25.player.Character)
        end
    end
    if getgenv().etheral.Watermark.Enabled then
        local function u32(p27)
            local v28 = p27:FindFirstChild('UpperTorso') or p27:FindFirstChild('Torso')

            if v28 then
                local _BillboardGui = Instance.new('BillboardGui')

                _BillboardGui.Size = UDim2.new(0, 24, 0, 24)
                _BillboardGui.Adornee = v28
                _BillboardGui.AlwaysOnTop = true
                _BillboardGui.Parent = p27

                local _etheral = Instance.new('etheral')

                _etheral.Size = UDim2.new(1, 2, 1, 2)
                _etheral.BackgroundTransparency = 1
                _etheral.Text = getgenv().etheral.Watermark.Text
                _etheral.TextScaled = true
                _etheral.TextColor3 = Color3.fromRGB(0, 0, 0)
                _etheral.Font = getgenv().etheral.Watermark.Font
                _etheral.TextStrokeTransparency = getgenv().etheral.Watermark.OutlineTransparency
                _etheral.Parent = _BillboardGui

                local _etheral2 = Instance.new('etheral')

                _etheral2.Size = UDim2.new(1, 0, 1, 0)
                _etheral2.BackgroundTransparency = 1
                _etheral2.Text = getgenv().etheral.Watermark.Text
                _etheral2.TextSize = getgenv().etheral.Watermark.TextSize
                _etheral2.TextScaled = true
                _etheral2.TextColor3 = Color3.fromRGB(209, 206, 255)
                _etheral2.Font = getgenv().etheral.Watermark.Font
                _etheral2.TextStrokeTransparency = getgenv().etheral.Watermark.TextTransparency
                _etheral2.Parent = _BillboardGui
            end
        end

        local _Players = game:GetService('Players')

        _Players.PlayerAdded:Connect(function(p34)
            p34.CharacterAdded:Connect(function(p35)
                if p34 ~= game.Players.LocalPlayer then
                    u32(p35)
                end
            end)
        end)

        local v36, v37, v38 = pairs(_Players:GetPlayers())
        local v39 = u32

        while true do
            local v40

            v38, v40 = v36(v37, v38)

            if v38 == nil then
                break
            end
            if v40 ~= game.Players.LocalPlayer and v40.Character then
                v39(v40.Character)
            end
        end
    end
end)
