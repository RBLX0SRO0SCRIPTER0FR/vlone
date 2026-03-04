
if game:GetService('CoreGui'):FindFirstChild('ToraScript') then
    game:GetService('CoreGui').ToraScript:Destroy()
end

local v1 = loadstring(game:HttpGet('https://raw.githubusercontent.com/ToraScript/Script/main/test', true))()
local _InnovationAwards2024 = v1:CreateWindow('Innovation Awards 2024')

_InnovationAwards2024:AddButton({
    text = 'Show Vote Count',
    flag = 'button',
    callback = function()
        local v3, v4, v5 = pairs(game:GetService('Players').LocalPlayer.PlayerGui.TimedVoteUi.Nearby.Nominees:GetDescendants())

        while true do
            local v6

            v5, v6 = v3(v4, v5)

            if v5 == nil then
                break
            end
            if v6.name == 'VoteCount' then
                v6.Visible = true
            end
        end
    end,
})
_InnovationAwards2024:AddLabel({
    text = 'YouTube: Tora IsMe',
})
v1:Init()
