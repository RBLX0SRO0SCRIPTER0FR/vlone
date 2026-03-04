-- ts file was generated at discord.gg/25ms

local rem = game.workspace.Prison_ITEMS.giver['Remington 870']:GetChildren()[3]

if rem ~= nil then
    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = rem.CFrame + Vector3.new(0, 3, 0)
end
