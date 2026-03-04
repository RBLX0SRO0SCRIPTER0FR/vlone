
if game:GetService('CoreGui'):FindFirstChild('ToraScript') then
    game:GetService('CoreGui').ToraScript:Destroy()
end

local v1 = loadstring(game:HttpGet('https://raw.githubusercontent.com/ToraScript/Script/main/test', true))()
local _TheHaunt = v1:CreateWindow('The Haunt')

_TheHaunt:AddButton({
    text = 'Beat all pumpkins',
    flag = 'button',
    callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(511, 261, 223)

        game:GetService('ReplicatedStorage').Remotes.RequestTool:FireServer(unpack({
            'BaseballBat',
        }))

        local v3, v4, v5 = pairs(workspace.Pumpkin_Related:GetChildren())

        while true do
            local v6

            v5, v6 = v3(v4, v5)

            if v5 == nil then
                break
            end

            local v7 = {
                v6:GetAttribute('PumpkinId'),
                true,
            }

            game:GetService('ReplicatedStorage').Remotes.SmashRemote:FireServer(unpack(v7))
        end
    end,
})
_TheHaunt:AddButton({
    text = 'Check all Mirror',
    flag = 'button',
    callback = function()
        local v8, v9, v10 = pairs(workspace.World.Manor.Interior.Downstairs['Hall of Villains'].Mirror_Related:GetDescendants())

        while true do
            local v11

            v10, v11 = v8(v9, v10)

            if v10 == nil then
                break
            end
            if v11.Name == 'RewardCheck' then
                v11:FireServer()
            end
        end

        local v12, v13, v14 = pairs(workspace.World.Manor.Interior.Downstairs['Hall of Villains'].Mirror_Related:GetDescendants())

        while true do
            local v15

            v14, v15 = v12(v13, v14)

            if v14 == nil then
                break
            end
            if v15:FindFirstChild('ProximityPrompt') then
                game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(v15.Position)

                wait(0.2)
                fireproximityprompt(v15.ProximityPrompt)
                wait(0.2)
            end
        end
    end,
})
_TheHaunt:AddButton({
    text = 'Find Skull',
    flag = 'button',
    callback = function()
        local v16, v17, v18 = pairs(game.workspace:GetDescendants())

        while true do
            local v19

            v18, v19 = v16(v17, v18)

            if v18 == nil then
                break
            end
            if v19.Name == 'Unlock' and v19.ClassName == 'RemoteEvent' then
                game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(v19.Parent.Position)

                break
            end
        end
    end,
})
_TheHaunt:AddButton({
    text = 'Dig all',
    flag = 'button',
    callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(717, 176, 533)

        game:GetService('ReplicatedStorage').Remotes.RequestTool:FireServer(unpack({
            'Shovel',
        }))

        local v20, v21, v22 = pairs(workspace.Grave_Related:GetChildren())

        while true do
            local v23

            v22, v23 = v20(v21, v22)

            if v22 == nil then
                break
            end

            local v24 = {
                v23:GetAttribute('GraveId'),
                true,
            }

            game:GetService('ReplicatedStorage').Remotes.DigRemote:FireServer(unpack(v24))
        end
    end,
})
_TheHaunt:AddButton({
    text = 'Vote',
    flag = 'button',
    callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(474, 185, 309)
    end,
})
_TheHaunt:AddButton({
    text = 'Speed & Jumpe',
    flag = 'button',
    callback = function()
        game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = 50
        game.Players.LocalPlayer.Character.Humanoid.JumpPower = 100

        game:GetService('UserInputService').JumpRequest:Connect(function()
            game.Players.LocalPlayer.Character:FindFirstChildOfClass('Humanoid'):ChangeState('Jumping')
        end)
    end,
})
_TheHaunt:AddLabel({
    text = 'YouTube: Tora IsMe',
})
v1:Init()
