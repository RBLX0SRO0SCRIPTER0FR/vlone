
if game:GetService('CoreGui'):FindFirstChild('ToraScript') then
    game:GetService('CoreGui').ToraScript:Destroy()
end

local v1 = loadstring(game:HttpGet('https://raw.githubusercontent.com/liebertsx/Tora-Library/main/src/librarynew', true))()
local _BuildaScamEmpire = v1:CreateWindow('Build a Scam Empire!')

NFTs = {}

local v3, v4, v5 = pairs(game:GetService('ReplicatedStorage').Assets.Placeables:GetChildren())

while true do
    local v6

    v5, v6 = v3(v4, v5)

    if v5 == nil then
        break
    end

    table.insert(NFTs, v6.Name)
end

table.sort(NFTs)
_BuildaScamEmpire:AddList({
    text = 'Free all Scammer',
    flag = 'list',
    value = '::Select Scammer::',
    values = NFTs,
    callback = function(p7)
        local v8, v9, v10 = pairs(game:GetService('ReplicatedStorage').Communication.Functions:GetChildren())

        while true do
            local v11

            v10, v11 = v8(v9, v10)

            if v10 == nil then
                break
            end

            local v12 = {
                {
                    Name = p7,
                    Pivot = game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame * CFrame.new(0, -3, 0) * CFrame.Angles(-3.1415927410125732, 0, -3.1415927410125732),
                },
            }

            v11:InvokeServer(unpack(v12))
        end
    end,
})
_BuildaScamEmpire:AddLabel({
    text = 'YouTube: Tora IsMe',
})
v1:Init()
