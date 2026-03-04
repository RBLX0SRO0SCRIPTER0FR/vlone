
if game:GetService('CoreGui'):FindFirstChild('ToraScript') then
    game:GetService('CoreGui').ToraScript:Destroy()
end

local v1 = loadstring(game:HttpGet('https://raw.githubusercontent.com/liebertsx/Tora-Library/main/src/librarynew', true))()
local _BrookhavenRP = v1:CreateWindow('Brookhaven RP')

_BrookhavenRP:AddButton({
    text = 'Halloween Quest',
    flag = 'button',
    callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(180, 5, -176)
    end,
})
_BrookhavenRP:AddToggle({
    text = 'Find Candy',
    flag = 'toggle',
    state = false,
    callback = function(p3)
        _G.Find = p3

        print('Find: ', p3)

        if p3 then
            Find()
        end
    end,
})

function Find()
    spawn(function()
        _G.Find = true

        while _G.Find do
            wait()
            pcall(function()
                local v4, v5, v6 = pairs(workspace:GetChildren())

                while true do
                    local v7

                    v6, v7 = v4(v5, v6)

                    if v6 == nil then
                        break
                    end
                    if string.find(v7.Name, 'EggHunt_') then
                        local v8, v9, v10 = pairs(v7:GetDescendants())

                        while true do
                            local v11

                            v10, v11 = v8(v9, v10)

                            if v10 == nil then
                                break
                            end
                            if v11:IsA('TouchTransmitter') then
                                game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v11.Parent.CFrame
                            end
                        end
                    end
                end

                if game.Players.LocalPlayer.Character.Humanoid.Sit == true then
                    game.Players.LocalPlayer.Character.Humanoid.Jump = true
                end

                wait(0.2)
            end)
        end
    end)
end

_BrookhavenRP:AddLabel({
    text = 'YouTube: Tora IsMe',
})
v1:Init()
