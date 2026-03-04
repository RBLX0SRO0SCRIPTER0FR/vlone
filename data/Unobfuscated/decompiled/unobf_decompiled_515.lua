
pcall(function()
    wait(0.4)
    game.StarterGui:SetCore('SendNotification', {
        Title = 'made by kr4sk#4464',
        Text = 'enjoy king',
        Duration = 8,
    })
end)
wait(1)
pcall(function()
    wait(0.4)
    game.StarterGui:SetCore('SendNotification', {
        Title = 'HEY!!',
        Text = 'fixed lag when you shoot',
        Duration = 8,
    })
end)
game:GetService('RunService').Heartbeat:Connect(function()
    pcall(function()
        local v1, v2, v3 = pairs(game.Players:GetChildren())

        while true do
            local v4

            v3, v4 = v1(v2, v3)

            if v3 == nil then
                break
            end
            if v4.Name ~= game.Players.LocalPlayer.Name then
                local _HumanoidRootPart = v4.Character.HumanoidRootPart

                _HumanoidRootPart.Velocity = Vector3.new(0, 0, 0)
                _HumanoidRootPart.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
            end
        end
    end)
end)
