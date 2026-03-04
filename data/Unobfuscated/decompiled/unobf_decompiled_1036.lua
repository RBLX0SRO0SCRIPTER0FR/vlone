
local u1 = loadstring(game:HttpGet('https://raw.githubusercontent.com/insanedude59/notiflib/main/main'))()
local v2 = u1

u1.Notification(v2, 'controls', Autobind .. ' = auto, ' .. Burstbind .. ' = burst, ' .. Singlebind .. ' = single', 'GothamSemibold', 'Gotham', 5)

getgenv().ssss = game.Players.LocalPlayer:GetMouse()

ssss.KeyDown:connect(function(p3)
    if p3 == Autobind then
        local _Character = game.Players.LocalPlayer.Character

        if _Character then
            _Character = game.Players.LocalPlayer.Character:FindFirstChildOfClass('Tool')
        end
        if _Character then
            _Character:FindFirstChild('CurrentValues'):FindFirstChild('FireType').Value = 'FullAuto'

            u1:Notification('Auto', 'Auto', 'GothamSemibold', 'Gotham', 0.75)
        end
    end
end)
ssss.KeyDown:connect(function(p5)
    if p5 == Burstbind then
        local _Character2 = game.Players.LocalPlayer.Character

        if _Character2 then
            _Character2 = game.Players.LocalPlayer.Character:FindFirstChildOfClass('Tool')
        end
        if _Character2 then
            _Character2:FindFirstChild('CurrentValues'):FindFirstChild('FireType').Value = 'Burst'

            u1:Notification('Burst', 'Burst', 'GothamSemibold', 'Gotham', 0.75)
        end
    end
end)
ssss.KeyDown:connect(function(p7)
    if p7 == Singlebind then
        local _Character3 = game.Players.LocalPlayer.Character

        if _Character3 then
            _Character3 = game.Players.LocalPlayer.Character:FindFirstChildOfClass('Tool')
        end
        if _Character3 then
            _Character3:FindFirstChild('CurrentValues'):FindFirstChild('FireType').Value = 'Single'

            u1:Notification('Single', 'Single', 'GothamSemibold', 'Gotham', 0.75)
        end
    end
end)
