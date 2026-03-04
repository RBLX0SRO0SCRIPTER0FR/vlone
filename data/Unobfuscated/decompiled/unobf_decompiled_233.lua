
if game:GetService('CoreGui'):FindFirstChild('ToraScript') then
    game:GetService('CoreGui').ToraScript:Destroy()
end

local v1 = loadstring(game:HttpGet('https://raw.githubusercontent.com/ToraScript/Script/main/test', true))()
local _TheClassicEvent = v1:CreateWindow('The Classic Event')

_TheClassicEvent:AddButton({
    text = 'Finish Obby 1',
    flag = 'button',
    callback = function()
        for v3 = 1, 7 do
            local v4 = workspace['Obby Island'].Obbies.Obby1.Checkpoints[tostring(v3)]
            local v5, v6, v7 = pairs(v4:GetDescendants(v3))

            while true do
                local v8

                v7, v8 = v5(v6, v7)

                if v7 == nil then
                    break
                end
                if v8:IsA('TouchTransmitter') then
                    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(v8.Parent.Position) * CFrame.new(0, 10, 0)

                    wait(1)
                end
            end
        end
    end,
})
_TheClassicEvent:AddButton({
    text = 'Finish Obby 2',
    flag = 'button',
    callback = function()
        for v9 = 1, 7 do
            local v10 = workspace['Obby Island'].Obbies.Obby2.Checkpoints[tostring(v9)]
            local v11, v12, v13 = pairs(v10:GetDescendants(v9))

            while true do
                local v14

                v13, v14 = v11(v12, v13)

                if v13 == nil then
                    break
                end
                if v14:IsA('TouchTransmitter') then
                    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(v14.Parent.Position) * CFrame.new(0, 10, 0)

                    wait(1)
                end
            end
        end
    end,
})
_TheClassicEvent:AddButton({
    text = 'Collect BuriedTreasure',
    flag = 'button',
    callback = function()
        local v15, v16, v17 = pairs(workspace.QuestRewards.BuriedTreasure:GetDescendants())

        while true do
            local v18

            v17, v18 = v15(v16, v17)

            if v17 == nil then
                break
            end
            if v18:FindFirstChild('ProximityPrompt') then
                game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(v18.Position)

                fireproximityprompt(v18.ProximityPrompt)
            end
        end
    end,
})
_TheClassicEvent:AddButton({
    text = 'Collect SecretRewards',
    flag = 'button',
    callback = function()
        local v19, v20, v21 = pairs(workspace.QuestRewards.SecretRewards:GetDescendants())

        while true do
            local v22

            v21, v22 = v19(v20, v21)

            if v21 == nil then
                break
            end
            if v22:FindFirstChild('ProximityPrompt') then
                game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(v22.Position)

                wait(0.2)
                fireproximityprompt(v22.ProximityPrompt)
                wait(0.2)
            end
        end
    end,
})
_TheClassicEvent:AddButton({
    text = 'Finish Minecart',
    flag = 'button',
    callback = function()
        local v23, v24, v25 = pairs(workspace.CartRide.Minecart:GetDescendants())

        while true do
            local v26

            v25, v26 = v23(v24, v25)

            if v25 == nil then
                break
            end
            if v26:IsA('TouchTransmitter') then
                firetouchinterest(game.Players.LocalPlayer.Character.HumanoidRootPart, v26.Parent, 0)
                wait()
                firetouchinterest(game.Players.LocalPlayer.Character.HumanoidRootPart, v26.Parent, 1)
            end
        end
    end,
})
_TheClassicEvent:AddToggle({
    text = 'Auto Flag',
    flag = 'toggle',
    state = false,
    callback = function(p27)
        _G.Flag = p27

        print('Flag: ', p27)

        if p27 then
            Flag()
        end
    end,
})

function Flag()
    spawn(function()
        _G.Flag = true

        while _G.Flag do
            wait()
            pcall(function()
                game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = workspace.FlagStands.BlueFlagStand:GetPivot('WorldPivot')

                wait(1)

                game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = workspace.FlagStands.RedFlagStand:GetPivot('WorldPivot')

                wait(1)
            end)
        end
    end)
end

_TheClassicEvent:AddLabel({
    text = 'YouTube: Tora IsMe',
})
v1:Init()
