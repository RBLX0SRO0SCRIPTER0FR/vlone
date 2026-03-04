
if game:GetService('CoreGui'):FindFirstChild('ToraScript') then
    game:GetService('CoreGui').ToraScript:Destroy()
end

local v1 = loadstring(game:HttpGet('https://raw.githubusercontent.com/ToraScript/Script/main/test', true))()
local _RolidayRumble2021 = v1:CreateWindow('Roliday Rumble 2021')

_RolidayRumble2021:AddToggle({
    text = 'Auto Kill',
    flag = 'toggle',
    state = false,
    callback = function(p3)
        _G.Kill = p3

        print('Kill: ', p3)

        if p3 then
            Kill()
        end
    end,
})

function Kill()
    spawn(function()
        _G.Kill = true

        while _G.Kill do
            wait()
            pcall(function()
                local v4, v5, v6 = pairs(workspace.Entities:GetChildren())

                while true do
                    local v7

                    v6, v7 = v4(v5, v6)

                    if v6 == nil then
                        break
                    end
                    if v7:GetAttribute('enemyType') then
                        local v8 = {
                            v7,
                            game:GetService('Players').LocalPlayer.Character,
                            'playerPunch1',
                        }

                        game:GetService('ReplicatedStorage')._NETWORK.EntityDamaged:FireServer(unpack(v8))
                    end
                end

                wait()
            end)
        end
    end)
end

_RolidayRumble2021:AddToggle({
    text = 'Auto Next',
    flag = 'toggle',
    state = false,
    callback = function(p9)
        _G.Next = p9

        print('Next: ', p9)

        if p9 then
            Next()
        end
    end,
})

function Next()
    spawn(function()
        _G.Next = true

        while _G.Next do
            wait()
            pcall(function()
                game:GetService('ReplicatedStorage')._NETWORK.DialogCompleted:FireServer()
                wait(1)
            end)
        end
    end)
end

_RolidayRumble2021:AddSlider({
    text = 'HipHeight',
    flag = 'slider1',
    value = 2,
    min = 2,
    max = 25,
    callback = function(p10)
        game.Players.LocalPlayer.Character.Humanoid.HipHeight = p10
    end,
})
_RolidayRumble2021:AddButton({
    text = 'Get Ice Brain',
    flag = 'button',
    callback = function()
        game:GetService('TeleportService'):Teleport(6160434063)
    end,
})
_RolidayRumble2021:AddLabel({
    text = 'YouTube: Tora IsMe',
})
v1:Init()
