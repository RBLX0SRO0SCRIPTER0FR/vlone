
if game:GetService('CoreGui'):FindFirstChild('ToraScript') then
    game:GetService('CoreGui').ToraScript:Destroy()
end

local v1 = loadstring(game:HttpGet('https://raw.githubusercontent.com/liebertsx/Tora-Library/main/src/librarynew', true))()
local _EvadeEVENT = v1:CreateWindow('Evade (EVENT)')

_EvadeEVENT:AddToggle({
    text = 'Collect Items',
    flag = 'toggle',
    state = false,
    callback = function(p3)
        _G.Items = p3

        print('Items: ', p3)

        if p3 then
            Items()
        end
    end,
})

function Items()
    spawn(function()
        _G.Items = true

        while _G.Items do
            wait()
            pcall(function()
                local v4, v5, v6 = pairs(workspace.Game.Effects.Tickets:GetChildren())
                local v7, v8 = v4(v5, v6)

                if v7 ~= nil then
                    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(v8.HumanoidRootPart.Position)
                end

                wait()
            end)
        end
    end)
end

_EvadeEVENT:AddToggle({
    text = 'Avoid Nextbot',
    flag = 'toggle',
    state = false,
    callback = function(p9)
        _G.Avoid = p9

        print('Avoid: ', p9)

        if p9 then
            Avoid()
        end
    end,
})

function Avoid()
    spawn(function()
        _G.Avoid = true

        while _G.Avoid do
            wait()
            pcall(function()
                local _LocalPlayer = game:GetService('Players').LocalPlayer

                local function u18()
                    local v11, v12, v13 = pairs(workspace.Game.Players:GetChildren())
                    local v14 = 30
                    local v15 = nil

                    while true do
                        local v16

                        v13, v16 = v11(v12, v13)

                        if v13 == nil then
                            break
                        end
                        if v16:GetAttribute('AI') == true and v16:FindFirstChild('HumanoidRootPart') then
                            local _Magnitude = (_LocalPlayer.Character:FindFirstChild('HumanoidRootPart').Position - v16.HumanoidRootPart.Position).Magnitude

                            if _Magnitude < v14 then
                                v15 = v16
                                v14 = _Magnitude
                            end
                        end
                    end

                    return v15, v14
                end
                local function u24()
                    local v19, v20, v21 = pairs(workspace.Game.Map.ItemSpawns:GetChildren())
                    local v22 = {}

                    while true do
                        local v23

                        v21, v23 = v19(v20, v21)

                        if v21 == nil then
                            break
                        end
                        if v23.Name == 'ItemSpawn' then
                            table.insert(v22, v23)
                        end
                    end

                    if #v22 <= 0 then
                        return nil
                    else
                        return v22[math.random(1, #v22)]
                    end
                end

                (function()
                    local v25, v26 = u18()
                    local v27 = v25 and (v26 <= 30 and u24())

                    if v27 then
                        _LocalPlayer.Character:FindFirstChild('HumanoidRootPart').CFrame = v27.CFrame
                    end
                end)()
                wait()
            end)
        end
    end)
end

_EvadeEVENT:AddLabel({
    text = 'YouTube: Tora IsMe',
})
v1:Init()
