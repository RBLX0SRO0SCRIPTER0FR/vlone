
local _Main = loadstring(game:HttpGet('https://raw.githubusercontent.com/bloodball/-back-ups-for-libs/main/wall%20v3'))():CreateWindow('Crystal Quest'):CreateFolder('Main')

_Main:Button('Skip Quest', function()
    local v2, v3, v4 = pairs(game:GetService('Workspace').World.Zones:GetDescendants())

    while true do
        local v5

        v4, v5 = v2(v3, v4)

        if v4 == nil then
            break
        end
        if v5:IsA('TouchTransmitter') then
            firetouchinterest(game.Players.LocalPlayer.Character.HumanoidRootPart, v5.Parent, 0)
            wait()
            firetouchinterest(game.Players.LocalPlayer.Character.HumanoidRootPart, v5.Parent, 1)
        end
    end

    task.wait(1)

    local v6, v7, v8 = pairs(game.ReplicatedStorage:GetDescendants())

    while true do
        local v9

        v8, v9 = v6(v7, v8)

        if v8 == nil then
            break
        end
        if v9:IsA('RemoteEvent') then
            v9:FireServer()
        end
    end
end)
_Main:Button('Teleport to Boss', function()
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-676.5717163085938, 9.751440048217773, -772.45556640625)
end)
_Main:Label('YT: Tora IsMe', {
    TextSize = 20,
    TextColor = Color3.fromRGB(255, 255, 255),
    BgColor = Color3.fromRGB(69, 69, 69),
})
