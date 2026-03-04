
if game:GetService('CoreGui'):FindFirstChild('ToraScript') then
    game:GetService('CoreGui').ToraScript:Destroy()
end

local v1 = loadstring(game:HttpGet('https://raw.githubusercontent.com/ToraScript/Script/main/test', true))()
local _FentyBeauty = v1:CreateWindow('Fenty Beauty')

_FentyBeauty:AddToggle({
    text = 'Auto Grab Items',
    flag = 'toggle',
    state = false,
    callback = function(p3)
        _G.Grab = p3

        print('Grab: ', p3)

        if p3 then
            Grab()
        end
    end,
})

function Grab()
    spawn(function()
        _G.Grab = true

        while _G.Grab do
            wait()
            pcall(function()
                game:GetService('ReplicatedStorage').Remotes.FentyRollFunction:InvokeServer()
                game:GetService('ReplicatedStorage').Remotes.ProductDecisionFunction:InvokeServer(unpack({
                    'equip',
                }))
                wait()
            end)
        end
    end)
end

_FentyBeauty:AddToggle({
    text = 'Auto Sell Items',
    flag = 'toggle',
    state = false,
    callback = function(p4)
        _G.Sell = p4

        print('Sell: ', p4)

        if p4 then
            Sell()
        end
    end,
})

function Sell()
    spawn(function()
        _G.Sell = true

        while _G.Sell do
            wait()
            pcall(function()
                local v5, v6, v7 = pairs(game:GetService('ReplicatedStorage').Assets.FentyProducts:GetChildren())

                while true do
                    local v8

                    v7, v8 = v5(v6, v7)

                    if v7 == nil then
                        break
                    end

                    local v9 = {
                        v8.Name,
                    }

                    game:GetService('ReplicatedStorage').Remotes.DiscardProductFunction:InvokeServer(unpack(v9))
                end

                for v10 = 1, 10 do
                    local v11 = {
                        'HydraVizorHuezShade' .. v10,
                    }

                    game:GetService('ReplicatedStorage').Remotes.DiscardProductFunction:InvokeServer(unpack(v11))
                end

                game:GetService('ReplicatedStorage').Remotes.DiscardProductFunction:InvokeServer('FentyParfumBodyCreme')
                game:GetService('ReplicatedStorage').Remotes.DiscardProductFunction:InvokeServer('BeautyMatchStix')
                game:GetService('ReplicatedStorage').Remotes.DiscardProductFunction:InvokeServer('GlossBombNewMajorFlex')
                wait(0.5)
            end)
        end
    end)
end

_FentyBeauty:AddButton({
    text = 'Sell Items',
    flag = 'button',
    callback = function()
        local v12, v13, v14 = pairs(game:GetService('ReplicatedStorage').Assets.FentyProducts:GetChildren())

        while true do
            local v15

            v14, v15 = v12(v13, v14)

            if v14 == nil then
                break
            end

            local v16 = {
                v15.Name,
            }

            game:GetService('ReplicatedStorage').Remotes.DiscardProductFunction:InvokeServer(unpack(v16))
        end

        for v17 = 1, 10 do
            local v18 = {
                'HydraVizorHuezShade' .. v17,
            }

            game:GetService('ReplicatedStorage').Remotes.DiscardProductFunction:InvokeServer(unpack(v18))
        end

        game:GetService('ReplicatedStorage').Remotes.DiscardProductFunction:InvokeServer('FentyParfumBodyCreme')
        game:GetService('ReplicatedStorage').Remotes.DiscardProductFunction:InvokeServer('BeautyMatchStix')
    end,
})
_FentyBeauty:AddButton({
    text = 'Buy inventory slots',
    flag = 'button',
    callback = function()
        game:GetService('ReplicatedStorage').Remotes.UpgradeInventoryCapacityFunction:InvokeServer()
    end,
})
_FentyBeauty:AddLabel({
    text = 'YouTube: Tora IsMe',
})
v1:Init()
