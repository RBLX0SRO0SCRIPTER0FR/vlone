
if game:GetService('CoreGui'):FindFirstChild('ToraScript') then
    game:GetService('CoreGui').ToraScript:Destroy()
end

local v1 = loadstring(game:HttpGet('https://raw.githubusercontent.com/liebertsx/Tora-Library/main/src/librarynew', true))()
local __99NightsintheBunker = v1:CreateWindow('99 Nights in the Bunker')

NFTs = {}

local v3, v4, v5 = pairs(game:GetService('ReplicatedStorage').Assets.Tools:GetDescendants())

while true do
    local v6

    v5, v6 = v3(v4, v5)

    if v5 == nil then
        break
    end
    if v6:IsA('Tool') then
        table.insert(NFTs, v6.Name)
    end
end

__99NightsintheBunker:AddList({
    text = 'Give any Items',
    flag = 'list',
    value = '==Select Items==',
    values = NFTs,
    callback = function(p7)
        local v8 = {
            p7,
            game.Players.LocalPlayer.Character.HumanoidRootPart.Position,
        }

        game:GetService('ReplicatedStorage').Events.SpawnTool:FireServer(unpack(v8))
    end,
})
__99NightsintheBunker:AddLabel({
    text = 'YouTube: Tora IsMe',
})
v1:Init()
