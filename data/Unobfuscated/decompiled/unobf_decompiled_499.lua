
getgenv().Remove_Grass = false
getgenv().Remove_Trees = false
getgenv().Remove_Walls = false

local u1 = true

local function u3()
    game.Players.LocalPlayer.Character.Humanoid.AnimationPlayed:Connect(function(p2)
        if p2.Animation.AnimationId == 'rbxassetid://15520132233' then
            u1 = false

            wait(4)

            u1 = true
        end
    end)
end

game:GetService('RunService').RenderStepped:Connect(function()
    local v4 = next
    local v5, v6 = game.Workspace.Thrown:GetDescendants()

    while true do
        local v7

        v6, v7 = v4(v5, v6)

        if v6 == nil then
            break
        end
        if v7:IsA('BasePart') and (v7 ~= nil and u1) or v7:IsA('ParticleEmitter') and (v7 ~= nil and u1) then
            v7:Destroy()
        end
    end

    local v8 = next
    local v9, v10 = game.Workspace.Terrain:GetDescendants()

    while true do
        local v11

        v10, v11 = v8(v9, v10)

        if v10 == nil then
            break
        end
        if v11:IsA('ParticleEmitter') and v11 ~= nil then
            v11:Destroy()
        end
    end
end)

if Remove_Grass then
    workspace.Map.Grass:Destroy()
    workspace.Map.GrassBottom:Destroy()
    workspace.Map.GrassTop:Destroy()
end
if Remove_Trees then
    workspace.Map.Trees:Destroy()
end
if Remove_Walls then
    workspace.Map.Walls:Destroy()
end

game.StarterGui:SetCore('SendNotification', {
    Title = 'Anti Lag V2 Loaded!',
    Text = 'Script Made By ItsLouisPlayz On Youtube',
    Icon = '',
    Duration = 3,
})
u3()
game.Players.LocalPlayer.CharacterAdded:Connect(function()
    wait(0.5)
    u3()
end)
