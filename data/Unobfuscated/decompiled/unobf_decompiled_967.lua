
getgenv().Death_Port_SkillMaker_Create = function(p1, p2, p3, p4, p5)
    if game.Players.LocalPlayer.Backpack:FindFirstChild(p1) then
        game.Players.LocalPlayer.Backpack:FindFirstChild(p1):Destroy()
    end

    local _Tool = Instance.new('Tool')

    _Tool.Name = p1
    _Tool.RequiresHandle = false
    _Tool.CanBeDropped = false

    _Tool:SetAttribute('Skill', true)

    _Tool.Parent = game.Players.LocalPlayer.Backpack

    if p2 ~= nil then
        game:GetService('Players').LocalPlayer.PlayerGui.Hotbar.Backpack.Hotbar[#game.Players.LocalPlayer.Backpack:GetChildren()].Base.Reuse.Visible = true
        game:GetService('Players').LocalPlayer.PlayerGui.Hotbar.Backpack.Hotbar[#game.Players.LocalPlayer.Backpack:GetChildren()].Base.Reuse.Text = p2
        game:GetService('Players').LocalPlayer.PlayerGui.Hotbar.Backpack.Hotbar[#game.Players.LocalPlayer.Backpack:GetChildren()].Base.Reuse.Reuse.Text = p2
    end

    _Tool.Equipped:Connect(function()
        _Tool.Enabled = false

        task.spawn(function()
            local v7, v8, v9 = pairs(game:GetService('Players').LocalPlayer.PlayerGui.Hotbar.Backpack.Hotbar:GetChildren())

            while true do
                local u10

                v9, u10 = v7(v8, v9)

                if v9 == nil then
                    break
                end
                if u10:FindFirstChild('Base') and (u10:FindFirstChild('Base'):FindFirstChild('ToolName').Text == p1 and not u10.Base:FindFirstChild('Cooldown')) then
                    task.spawn(function()
                        if p5 ~= nil and not u10.Base:FindFirstChild('Cooldown') then
                            p5()
                        end
                    end)

                    local _Base = u10.Base

                    hrb = game:GetService('Players').LocalPlayer.PlayerGui.Hotbar.Backpack.LocalScript.Cooldown:Clone()
                    hrb.Parent = _Base

                    game:GetService('TweenService'):Create(hrb, TweenInfo.new(p3, Enum.EasingStyle.Linear), {
                        Size = UDim2.new(1, 0, 0, 0),
                    }):Play()

                    if p4 and p4 ~= nil then
                        local v12 = game:GetService('Players').LocalPlayer.PlayerGui.Hotbar.Backpack.LocalScript.Flipbook:Clone()

                        v12.Parent = _Base
                        v12.LocalScript.Enabled = true
                    end

                    task.delay(p3, function()
                        _Tool.Enabled = true

                        hrb:Destroy()

                        _Base.BackgroundColor3 = Color3.fromRGB(255, 255, 255)

                        game:GetService('TweenService'):Create(_Base, TweenInfo.new(0.28982999, Enum.EasingStyle.Linear), {
                            BackgroundColor3 = Color3.fromRGB(31, 31, 31),
                        }):Play()
                    end)
                end
            end
        end)
    end)
end
