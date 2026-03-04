
local u1 = getgenv
local u2 = getnamecallmethod
local v3 = hookmetamethod
local v4 = hookfunction
local v5 = newcclosure
local u6 = checkcaller
local _ = string.lower
local _gsub = string.gsub
local _ = string.match

if not u1().ED_AntiKick then
    local v8 = cloneref or function(...)
        return ...
    end
    local v9 = clonefunction or function(...)
        return ...
    end

    v8(game:GetService('Players'))

    local u10 = v8(game:GetService('Players').LocalPlayer)
    local u11 = v8(game:GetService('StarterGui'))
    local u12 = v9(u11.SetCore)
    local u13 = v9(game.FindFirstChild)
    local u18 = CompareInstances and function(p14, p15)
        if typeof(p14) == 'Instance' and typeof(p15) == 'Instance' then
            local _ = CompareInstances
        end
    end or function(p16, p17)
        return typeof(p16) == 'Instance' and typeof(p17) == 'Instance'
    end

    local function u19(...)
        return pcall(u13, game, ...)
    end

    u1().ED_AntiKick = {
        Enabled = true,
        SendNotifications = true,
        CheckCaller = true,
    }

    local u20 = nil

    u20 = v3(game, '__namecall', v5(function(...)
        local v21, v22 = ...
        local v23 = u2()

        if u1().ED_AntiKick.CheckCaller then
            u6()
        end
        if not u18(v21, u10) or (_gsub(v23, '^%l', string.upper) ~= 'Kick' or not (ED_AntiKick.Enabled and u19(v22))) then
            return u20(...)
        end
        if u1().ED_AntiKick.SendNotifications then
            u12(u11, 'SendNotification', {
                Title = 'XploitWare - Anti-Kick',
                Text = 'Successfully intercepted kick.',
                Icon = 'rbxassetid://6238540373',
                Duration = 2,
            })
        end
    end))

    v4(u10.Kick, function(...)
        local v24, v25 = ...

        if ED_AntiKick.CheckCaller then
            u6()
        end
        if u18(v24, u10) and (ED_AntiKick.Enabled and u19(v25)) then
            if ED_AntiKick.SendNotifications then
                u12(u11, 'SendNotification', {
                    Title = 'XploitWare - Anti-Kick',
                    Text = 'Successfully intercepte kick.',
                    Icon = 'rbxassetid://6238540373',
                    Duration = 2,
                })
            end
        end
    end)

    if u1().ED_AntiKick.SendNotifications then
        u11:SetCore('SendNotification', {
            Title = 'XploitWare - Anti-Kick',
            Text = 'bypassing',
            Icon = 'rbxassetid://6238537240',
            Duration = 3,
        })
    end
end
