
showNotification('\u{fffd}\u{43d}\u{442}\u{438}\u{431}\u{430}\u{43d} \u{437}\u{430}\u{43f}\u{443}\u{449}\u{435}\u{43d}')

local _ = game:GetService('ReplicatedStorage').Events

task.spawn(function()
    while true do
        game:GetService('ReplicatedStorage'):FindFirstChild('UpdateTurrets')
        task.wait(0.5)
    end
end)

local u1 = nil

u1 = hookfunction(Instance.new, function(p2, p3)
    if p2 == 'RemoteEvent' and tostring(p3) == 'ReplicatedStorage' then
        return nil
    else
        return u1(p2, p3)
    end
end)

local u4 = nil

u4 = hookmetamethod(game, '__namecall', function(p5, ...)
    if tostring(p5) ~= 'UpdateTurrets' or getnamecallmethod() ~= 'FireServer' then
        if tostring(p5) ~= 'IWantToBeBanned' or getnamecallmethod() ~= 'FireServer' then
            if tostring(p5) ~= 'IWantToBeBannedServer' or getnamecallmethod() ~= 'InvokeServer' then
                if tostring(p5) ~= 'Fire' or getnamecallmethod() ~= 'FireServer' then
                    if tostring(p5) ~= 'ScriptTest' or getnamecallmethod() ~= 'FireServer' then
                        return u4(p5, ...)
                    else
                        return nil
                    end
                else
                    return nil
                end
            else
                return nil
            end
        else
            return nil
        end
    else
        return nil
    end
end)
