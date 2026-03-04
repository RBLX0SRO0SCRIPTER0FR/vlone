
if game:GetService('CoreGui'):FindFirstChild('ToraScript') then
    game:GetService('CoreGui').ToraScript:Destroy()
end

local v1 = loadstring(game:HttpGet('https://raw.githubusercontent.com/liebertsx/Tora-Library/main/src/librarynew', true))()
local _BuildaCar = v1:CreateWindow('Build a Car')

_BuildaCar:AddToggle({
    text = 'Cash Farm',
    flag = 'toggle',
    state = false,
    callback = function(p3)
        _G.Cash = p3

        print('Cash: ', p3)

        if p3 then
            Cash()
        end
    end,
})

function Cash()
    spawn(function()
        _G.Cash = true

        while _G.Cash do
            wait()
            pcall(function()
                workspace.__THINGS.__REMOTES.vehicle_spawn:InvokeServer()
                wait(0.2)

                game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame * CFrame.new(0, 100, 9000000000)

                wait(0.2)
                workspace.__THINGS.__REMOTES.vehicle_stop:InvokeServer()
                wait(0.2)
            end)
        end
    end)
end

_BuildaCar:AddToggle({
    text = 'Auto Buy (all)',
    flag = 'toggle',
    state = false,
    callback = function(p4)
        _G.Buy = p4

        print('Buy: ', p4)

        if p4 then
            Buy()
        end
    end,
})

function Buy()
    spawn(function()
        _G.Buy = true

        while _G.Buy do
            wait()
            pcall(function()
                local v5, v6, v7 = pairs(game:GetService('ReplicatedStorage').__DIRECTORY.Components:GetChildren())

                while true do
                    local v8

                    v7, v8 = v5(v6, v7)

                    if v7 == nil then
                        break
                    end

                    workspace.__THINGS.__REMOTES.merchant_purchase:InvokeServer(v8.Name)
                    wait(0.2)
                end

                wait(1)
            end)
        end
    end)
end

_BuildaCar:AddLabel({
    text = 'YouTube: Tora IsMe',
})
v1:Init()
