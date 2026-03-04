
local v10, u11 = pcall(function()
    local u1 = {
        'CookiesService',
        'AdService',
        'BadgeService',
        'GamepadService',
        'AnimationFromVideoCreatorService',
    }
    local u2 = false
    local u3 = tick() + 15

    coroutine.wrap(function()
        local v4, v5, v6 = pairs(u1)

        while true do
            local v7

            v6, v7 = v4(v5, v6)

            if v6 == nil then
                break
            end

            local v8 = game:FindFirstChild(v7) or game:GetService(v7)

            if v8 and v8:FindFirstChildWhichIsA('RemoteEvent') then
                v8:FindFirstChildWhichIsA('RemoteEvent').Parent = Instance.new('Script', nil)
                u2 = true
            elseif v8 then
                v8.ChildAdded:Connect(function(p9)
                    if p9:IsA('RemoteEvent') then
                        p9.Parent = Instance.new('Script', nil)
                        u2 = true
                    end
                end)
            end
        end
    end)()
    coroutine.wrap(function()
        game:GetService('StarterGui'):SetCore('SendNotification', {
            Title = 'Executed!',
            Text = 'Bypassing Kick..',
        })

        repeat
            task.wait()
        until u2 == true or u3 < tick()

        if u2 then
            game:GetService('StarterGui'):SetCore('SendNotification', {
                Title = 'Success! (by 2AreYouMental110)',
                Text = 'If you still get kicked try executing before the game loads or use a different executor!',
            })
        else
            game:GetService('StarterGui'):SetCore('SendNotification', {
                Title = 'Remote Not Found!',
                Text = 'Script likely executed before.',
            })
        end
    end)()
end)

if not v10 then
    pcall(function()
        game:GetService('StarterGui'):SetCore('SendNotification', {
            Title = 'Error Caught!',
            Text = u11,
        })
    end)
end
