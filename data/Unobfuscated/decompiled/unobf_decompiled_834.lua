
local v1 = loadstring(game:HttpGet('https://raw.githubusercontent.com/MaGiXxScripter0/keysystemv2api/master/ui/xrer_mstudio45.lua'))()

v1.New({
    ApplicationName = 'ProjectX',
    Name = 'Cracked Banana',
    Info = 'The Key will last for 24 Hours & will only work on one device!\n 3 Checkpoints',
    DiscordInvite = '',
    AuthType = 'clientid',
})

repeat
    task.wait()
until v1.Finished() or v1.Closed

if v1.Finished() and v1.Closed == false then
    _G.Key = 'AfxcaxiRoblox'

    loadstring(game:HttpGet('https://raw.githubusercontent.com/RafakjRoblox/Crack/main/Banana%20No%20Key'))()
else
    print('Player closed the GUI.')
end
