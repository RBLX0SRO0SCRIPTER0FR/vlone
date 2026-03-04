
game:GetService('Players')

local v1 = 'https://raw.githubusercontent.com/pcgameslava213-gif/Rivals/refs/heads/main/urefhuwwne.lua'

(function()
    local v2 = tick()

    getgenv().startTime = v2
end)()

if getgenv().yetexecuted then
    game.StarterGui:SetCore('SendNotification', {
        Title = 'Notification',
        Text = 'Already executed...',
        Duration = 2,
    })
    game.StarterGui:SetCore('SendNotification', {
        Title = 'Notification',
        Text = 'Wait for it to load or exit game and try again.',
        Duration = 15,
    })
else
    getgenv().yetexecuted = true

    loadstring(game:HttpGet(v1))()
end
